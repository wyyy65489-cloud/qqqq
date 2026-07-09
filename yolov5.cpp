// YOLOv5 + ncnn inference for Oracle Bone Script detection (22 classes)
//
// Model: YOLOv5s_hat (depth=0.33, width=0.50), input 320x320, 22 classes
// Conversion: best.pt → torch.jit.trace → pnnx (optlevel=2, fp16=1)
// out0 format: pre-decoded boxes [cx,cy,w,h,obj,cls0..cls21] × 6300 detections
// Target platform: Loongson 2K1000 (MIPS64, LoongArch)
//
// Communication: TCP → PC Qt server (primary), UART fallback (optional)
//
// Usage:
//   ./yolov5 image.jpg              # single image mode
//   ./yolov5 --camera 0             # USB UVC camera + TCP
//   ./yolov5 --camera 0 --nodisplay # camera, headless (TCP only)
//   ./yolov5 --camera 0 --save      # camera + save result video

#include "layer.h"
#include "net.h"

#if defined(USE_NCNN_SIMPLEOCV)
#include "simpleocv.h"
#else
#include <opencv2/core/core.hpp>
#include <opencv2/highgui/highgui.hpp>
#include <opencv2/imgproc/imgproc.hpp>
#include <opencv2/videoio/videoio.hpp>
#endif

#include <float.h>
#include <stdio.h>
#include <stdlib.h>
#include <vector>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <termios.h>
#include <errno.h>
#include <sys/time.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <arpa/inet.h>
#include <netdb.h>

#define MAX_STRIDE 64

// ============ TCP Config (primary: 2K1000 → PC Qt server) ============
#define TCP_PC_IP   "192.168.137.1"   // PC IP (ipconfig), Qt server address
#define TCP_PORT    8888              // must match Qt server port
#define TCP_ENABLED 1                 // set 0 to disable TCP

static int tcp_sock = -1;

// ============ UART Config (fallback / optional) ============
#define UART_DEVICE   "/dev/ttyS3"
#define UART_BAUD     115200
#define UART_DATABITS 8
#define UART_PARITY    'N'
#define UART_STOPBITS 1

static int uart_fd = -1;

// ===================== TCP Functions =====================

static int tcp_connect(const char* ip, int port)
{
    int sock = socket(AF_INET, SOCK_STREAM, 0);
    if (sock < 0) {
        fprintf(stderr, "[TCP] socket() failed: %s\n", strerror(errno));
        return -1;
    }

    // Set TCP_NODELAY for low-latency sending
    int flag = 1;
    setsockopt(sock, IPPROTO_TCP, TCP_NODELAY, &flag, sizeof(flag));

    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_port   = htons(port);
    inet_pton(AF_INET, ip, &addr.sin_addr);

    // Non-blocking connect with 2-second timeout
    fcntl(sock, F_SETFL, O_NONBLOCK);

    int ret = connect(sock, (struct sockaddr*)&addr, sizeof(addr));
    if (ret < 0 && errno != EINPROGRESS) {
        fprintf(stderr, "[TCP] connect() failed: %s\n", strerror(errno));
        close(sock);
        return -1;
    }

    if (ret < 0) {
        // Wait for connection with timeout
        fd_set fdset;
        struct timeval tv = {2, 0};  // 2 seconds
        FD_ZERO(&fdset);
        FD_SET(sock, &fdset);
        ret = select(sock + 1, NULL, &fdset, NULL, &tv);
        if (ret <= 0) {
            fprintf(stderr, "[TCP] connect timeout to %s:%d\n", ip, port);
            close(sock);
            return -1;
        }
    }

    // Restore blocking mode
    fcntl(sock, F_SETFL, 0);

    fprintf(stderr, "[TCP] Connected to PC: %s:%d (fd=%d)\n", ip, port, sock);
    return sock;
}

static void tcp_disconnect()
{
    if (tcp_sock >= 0) {
        close(tcp_sock);
        tcp_sock = -1;
        fprintf(stderr, "[TCP] Disconnected\n");
    }
}

// Send null-terminated string via TCP (may silently drop if disconnected)
static void tcp_send_str(const char* str)
{
    if (tcp_sock < 0) return;

    int len = strlen(str);
    int written = 0;
    while (written < len) {
        int n = send(tcp_sock, str + written, len - written, MSG_NOSIGNAL);
        if (n <= 0) {
            if (n < 0) {
                fprintf(stderr, "[TCP] send error: %s\n", strerror(errno));
            }
            tcp_disconnect();
            return;
        }
        written += n;
    }
}

// ===================== UART Functions (fallback) =====================

static void uart_set_speed(int fd, int speed)
{
    struct termios opt;
    tcgetattr(fd, &opt);
    tcflush(fd, TCIOFLUSH);
    cfmakeraw(&opt);

    speed_t speed_code = B115200;
    struct { int name; speed_t code; } speeds[] = {
        {230400, B230400}, {115200, B115200}, {57600, B57600},
        {38400, B38400}, {19200, B19200}, {9600, B9600},
        {4800, B4800}, {2400, B2400}, {1200, B1200},
        {600, B600}, {300, B300},
    };
    for (int i = 0; i < 11; i++) {
        if (speed == speeds[i].name) {
            speed_code = speeds[i].code;
            break;
        }
    }
    cfsetispeed(&opt, speed_code);
    cfsetospeed(&opt, speed_code);

    if (tcsetattr(fd, TCSANOW, &opt) == -1) {
        fprintf(stderr, "uart_set_speed: tcsetattr() failed: %s\n", strerror(errno));
    }
    tcflush(fd, TCIOFLUSH);
}

static int uart_set_parity(int fd, int speed, int databits, char parity, int stopbits)
{
    uart_set_speed(fd, speed);
    struct termios options;
    if (tcgetattr(fd, &options) != 0) { return -1; }
    options.c_cflag &= ~CSIZE;
    switch (databits) { case 7: options.c_cflag |= CS7; break; case 8: options.c_cflag |= CS8; break; default: return -1; }
    if (parity == 'N' || parity == 'n') { options.c_cflag &= ~PARENB; options.c_iflag &= ~INPCK; }
    else if (parity == 'O' || parity == 'o') { options.c_cflag |= (PARODD | PARENB); options.c_iflag |= INPCK; }
    else if (parity == 'E' || parity == 'e') { options.c_cflag |= PARENB; options.c_cflag &= ~PARODD; options.c_iflag |= INPCK; }
    else return -1;
    switch (stopbits) { case 1: options.c_cflag &= ~CSTOPB; break; case 2: options.c_cflag |= CSTOPB; break; default: return -1; }
    if (parity != 'N' && parity != 'n') options.c_iflag |= INPCK;
    tcflush(fd, TCIFLUSH);
    return tcsetattr(fd, TCSANOW, &options);
}

static void uart_init(const char* device, int speed, int databits, char parity, int stopbits)
{
    fprintf(stderr, "[UART] Opening %s at %d baud %d%c%d ...\n", device, speed, databits, parity, stopbits);
    uart_fd = open(device, O_RDWR | O_NOCTTY);
    if (uart_fd < 0) {
        fprintf(stderr, "[UART] open(%s) failed: %s (skipping UART)\n", device, strerror(errno));
        uart_fd = -1;
        return;
    }
    if (uart_set_parity(uart_fd, speed, databits, parity, stopbits) != 0) {
        fprintf(stderr, "[UART] config failed, skipping\n");
        close(uart_fd); uart_fd = -1;
        return;
    }
    fprintf(stderr, "[UART] Open success: %s (fd=%d, %d baud %d%c%d)\n",
            device, uart_fd, speed, databits, parity, stopbits);
}

static void uart_send_str(const char* str)
{
    if (uart_fd < 0) return;
    int len = strlen(str), written = 0;
    while (written < len) {
        int n = write(uart_fd, str + written, len - written);
        if (n < 0) { fprintf(stderr, "[UART] write error: %s\n", strerror(errno)); break; }
        written += n;
    }
    tcdrain(uart_fd);
}

// ===================== Object / Detection =====================

struct Object
{
    cv::Rect_<float> rect;
    int label;
    float prob;
};

static const char* class_names[] = {
    "jin", "hu", "zhong", "ren", "bu", "da",
    "ling", "ri", "xie", "tian", "qi", "shou",
    "nian", "yue", "zhen", "xi", "zheng", "zi",
    "nan", "wang", "hai", "kui"
};
static const int NUM_CLASSES = sizeof(class_names) / sizeof(class_names[0]);

static const cv::Scalar BOX_COLORS[] = {
    cv::Scalar(255,0,0), cv::Scalar(0,255,0), cv::Scalar(0,0,255), cv::Scalar(255,255,0),
    cv::Scalar(0,255,255), cv::Scalar(255,0,255), cv::Scalar(128,0,128), cv::Scalar(0,128,128),
    cv::Scalar(128,128,0), cv::Scalar(128,128,128), cv::Scalar(64,0,0), cv::Scalar(192,0,0),
    cv::Scalar(64,128,0), cv::Scalar(0,64,0), cv::Scalar(64,0,128), cv::Scalar(0,0,192),
    cv::Scalar(255,128,0), cv::Scalar(128,0,255), cv::Scalar(255,0,128), cv::Scalar(0,128,255),
    cv::Scalar(128,255,0), cv::Scalar(0,255,128)
};

static inline float intersection_area(const Object& a, const Object& b)
{ cv::Rect_<float> inter = a.rect & b.rect; return inter.area(); }

static void qsort_descent_inplace(std::vector<Object>& f, int left, int right)
{
    int i = left, j = right;
    float p = f[(left + right) / 2].prob;
    while (i <= j) {
        while (f[i].prob > p) i++;
        while (f[j].prob < p) j--;
        if (i <= j) { std::swap(f[i], f[j]); i++; j--; }
    }
    #pragma omp parallel sections
    {
        #pragma omp section
        { if (left < j) qsort_descent_inplace(f, left, j); }
        #pragma omp section
        { if (i < right) qsort_descent_inplace(f, i, right); }
    }
}

static void qsort_descent_inplace(std::vector<Object>& f)
{ if (f.empty()) return; qsort_descent_inplace(f, 0, f.size() - 1); }

static void nms_sorted_bboxes(const std::vector<Object>& f, std::vector<int>& picked, float nms_thresh, bool agnostic = false)
{
    picked.clear();
    const int n = f.size();
    std::vector<float> areas(n);
    for (int i = 0; i < n; i++) areas[i] = f[i].rect.area();
    for (int i = 0; i < n; i++) {
        const Object& a = f[i];
        int keep = 1;
        for (int j = 0; j < (int)picked.size(); j++) {
            const Object& b = f[picked[j]];
            if (!agnostic && a.label != b.label) continue;
            float iarea = intersection_area(a, b);
            float uarea = areas[i] + areas[picked[j]] - iarea;
            if (iarea / uarea > nms_thresh) keep = 0;
        }
        if (keep) picked.push_back(i);
    }
}

static void parse_out0(const ncnn::Mat& out, float prob_threshold, std::vector<Object>& objects)
{
    const int num_features = out.w;
    const int num_dets     = out.h;
    const int num_class    = num_features - 5;

    static int debug_printed = 0;
    if (!debug_printed) {
        printf("  out0: w=%d h=%d c=%d (expect w=27 h=6300, 22 cls, pnnx export)\n", out.w, out.h, out.c);
        const float* d0 = out.row(0);
        printf("  DEBUG det[0]: cx=%.2f cy=%.2f w=%.2f h=%.2f obj=%.4f cls0=%.4f cls1=%.4f\n",
               d0[0], d0[1], d0[2], d0[3], d0[4], d0[5], d0[6]);
        debug_printed = 1;
    }

    for (int k = 0; k < num_dets; k++) {
        const float* det = out.row(k);
        float obj_conf = det[4];
        int class_index = 0;
        float class_score = -FLT_MAX;
        for (int c = 0; c < num_class; c++) {
            if (det[5 + c] > class_score) { class_index = c; class_score = det[5 + c]; }
        }
        float confidence = obj_conf * class_score;
        if (confidence >= prob_threshold) {
            float cx = det[0], cy = det[1], bw = det[2], bh = det[3];
            Object obj;
            obj.rect.x = cx - bw * 0.5f;
            obj.rect.y = cy - bh * 0.5f;
            obj.rect.width  = bw;
            obj.rect.height = bh;
            obj.label = class_index;
            obj.prob  = confidence;
            objects.push_back(obj);
        }
    }
}

// ===================== YOLOv5Detector =====================

struct YOLOv5Detector {
    ncnn::Net net;
    int target_size;
    float prob_threshold, nms_threshold;
    int model_loaded;

    YOLOv5Detector() : target_size(320), prob_threshold(0.25f), nms_threshold(0.45f), model_loaded(0) {}

    int load_model() {
        if (model_loaded) return 0;
        net.opt.use_vulkan_compute = false;
        net.opt.num_threads = 2;

        if (net.load_param("best.ncnn.param") == 0 && net.load_model("best.ncnn.bin") == 0) {
            fprintf(stderr, "[Model] Loaded best.ncnn (pnnx, 320x320, 22cls)\n");
            model_loaded = 1;
            return 0;
        }
        fprintf(stderr, "[Model] Trying yolov5_320_traced.ncnn.param...\n");
        if (net.load_param("yolov5_320_traced.ncnn.param") == 0 &&
            net.load_model("yolov5_320_traced.ncnn.bin") == 0) {
            fprintf(stderr, "[Model] Loaded yolov5_320_traced.ncnn (320x320)\n");
            model_loaded = 1;
            return 0;
        }
        fprintf(stderr, "[Model] FATAL: Cannot load model\n");
        return -1;
    }

    int detect(const cv::Mat& bgr, std::vector<Object>& objects) {
        if (!model_loaded) { fprintf(stderr, "[Model] Not loaded!\n"); return -1; }
        int img_w = bgr.cols, img_h = bgr.rows;
        int w = img_w, h = img_h;
        float scale = 1.f;
        if (w > h) { scale = (float)target_size / w; w = target_size; h = h * scale; }
        else       { scale = (float)target_size / h; h = target_size; w = w * scale; }

        ncnn::Mat in = ncnn::Mat::from_pixels_resize(bgr.data, ncnn::Mat::PIXEL_BGR2RGB, img_w, img_h, w, h);
        int wpad = target_size - w, hpad = target_size - h;
        ncnn::Mat in_pad;
        ncnn::copy_make_border(in, in_pad, hpad/2, hpad-hpad/2, wpad/2, wpad-wpad/2,
                                ncnn::BORDER_CONSTANT, 114.f);
        const float norm_vals[3] = {1/255.f, 1/255.f, 1/255.f};
        in_pad.substract_mean_normalize(0, norm_vals);

        ncnn::Extractor ex = net.create_extractor();
        ex.input("in0", in_pad);
        ncnn::Mat out;
        std::vector<Object> proposals;
        if (ex.extract("out0", out) == 0 && !out.empty()) {
            parse_out0(out, prob_threshold, proposals);
        } else {
            fprintf(stderr, "[Model] out0 failed\n"); return -1;
        }

        qsort_descent_inplace(proposals);
        std::vector<int> picked;
        nms_sorted_bboxes(proposals, picked, nms_threshold);

        objects.clear();
        for (int i = 0; i < (int)picked.size(); i++) {
            Object obj = proposals[picked[i]];
            float x0 = (obj.rect.x - wpad/2) / scale, y0 = (obj.rect.y - hpad/2) / scale;
            float x1 = (obj.rect.x + obj.rect.width  - wpad/2) / scale;
            float y1 = (obj.rect.y + obj.rect.height - hpad/2) / scale;
            x0 = std::max(x0, 0.f); y0 = std::max(y0, 0.f);
            x1 = std::min(x1, (float)img_w); y1 = std::min(y1, (float)img_h);
            if (x1 <= x0 || y1 <= y0) continue;
            obj.rect.x = x0; obj.rect.y = y0;
            obj.rect.width = x1 - x0; obj.rect.height = y1 - y0;
            objects.push_back(obj);
        }
        return 0;
    }
};

// ===================== Send detections =====================

// Format detection results into buffer, send over TCP (+ UART fallback)
// Deduplicate: for same class, keep only the one with highest confidence
static void send_detections(const std::vector<Object>& objects, int single_image_mode)
{
    if (objects.empty()) return;

    // Deduplicate: keep only highest-confidence detection per class
    std::vector<Object> best_per_class(NUM_CLASSES);
    int has_detection[NUM_CLASSES] = {0};

    for (size_t i = 0; i < objects.size(); i++) {
        const Object& obj = objects[i];
        int cls = obj.label;
        if (!has_detection[cls] || obj.prob > best_per_class[cls].prob) {
            best_per_class[cls] = obj;
            has_detection[cls] = 1;
        }
    }

    static char buf[4096];
    int pos = 0;
    buf[0] = '\0';

    for (int cls = 0; cls < NUM_CLASSES; cls++) {
        if (!has_detection[cls]) continue;
        const Object& obj = best_per_class[cls];
        int n = snprintf(buf + pos, sizeof(buf) - pos,
                         "%s,%.4f,%.1f,%.1f,%.1f,%.1f\n",
                         class_names[obj.label], obj.prob,
                         obj.rect.x, obj.rect.y,
                         obj.rect.width, obj.rect.height);
        if (n > 0 && pos + n < (int)sizeof(buf) - 1)
            pos += n;
        else break;
    }

    if (pos == 0) return;

    // Primary: TCP
#if TCP_ENABLED
    tcp_send_str(buf);
    // Only print TCP log in single-image mode (avoid spam in camera mode)
    if (single_image_mode) {
        fprintf(stderr, "[TCP] Sent %d detections to %s:%d\n",
                (int)objects.size(), TCP_PC_IP, TCP_PORT);
    }
#endif

    // Fallback: UART (if available)
    uart_send_str(buf);
}

// ===================== Drawing =====================

static void draw_boxes(cv::Mat& image, const std::vector<Object>& objects)
{
    for (size_t i = 0; i < objects.size(); i++) {
        const Object& obj = objects[i];
        cv::Scalar color = BOX_COLORS[obj.label % (sizeof(BOX_COLORS)/sizeof(BOX_COLORS[0]))];
        cv::rectangle(image, obj.rect, color, 2);
        char text[256];
        sprintf(text, "%s %.1f%%", class_names[obj.label], obj.prob * 100);
        int baseLine = 0;
        cv::Size ls = cv::getTextSize(text, cv::FONT_HERSHEY_SIMPLEX, 0.5, 1, &baseLine);
        int x = obj.rect.x, y = obj.rect.y - ls.height - baseLine;
        if (y < 0) y = 0;
        if (x + ls.width > image.cols) x = image.cols - ls.width;
        cv::rectangle(image, cv::Rect(cv::Point(x,y), cv::Size(ls.width, ls.height+baseLine)), color, -1);
        cv::putText(image, text, cv::Point(x, y+ls.height), cv::FONT_HERSHEY_SIMPLEX, 0.5, cv::Scalar(255,255,255), 1);
    }
}

// ===================== Single Image Mode =====================

static void detect_and_draw_single(cv::Mat& bgr, const std::vector<Object>& objects)
{
    fprintf(stderr, "Detections: %d\n", (int)objects.size());
    for (size_t i = 0; i < objects.size(); i++) {
        const Object& obj = objects[i];
        fprintf(stderr, "  %d = %s: %.5f at %.2f %.2f %.2f x %.2f\n",
                obj.label, class_names[obj.label], obj.prob,
                obj.rect.x, obj.rect.y, obj.rect.width, obj.rect.height);
    }
    draw_boxes(bgr, objects);
    send_detections(objects, 1);
    cv::imwrite("result.png", bgr);
    printf("Result saved as result.png\n");
}

// ===================== Camera Mode =====================

static double get_time_sec()
{ struct timeval tv; gettimeofday(&tv, NULL); return tv.tv_sec + tv.tv_usec * 1e-6; }

static int run_camera(int camera_id, int show_display, int save_video, const char* output_path)
{
    fprintf(stderr, "\n============================================\n");
    fprintf(stderr, "Opening camera /dev/video%d ...\n", camera_id);

    cv::VideoCapture cap(camera_id, cv::CAP_V4L2);
    if (!cap.isOpened()) {
        fprintf(stderr, "[Camera] ERROR: Cannot open /dev/video%d\n", camera_id);
        fprintf(stderr, "[Camera] Try: v4l2-ctl --list-devices  and  ls /dev/video*\n");
        return -1;
    }
    cap.set(cv::CAP_PROP_FRAME_WIDTH, 1280);
    cap.set(cv::CAP_PROP_FRAME_HEIGHT, 720);
    cap.set(cv::CAP_PROP_FPS, 15);
    cap.set(cv::CAP_PROP_BUFFERSIZE, 1);

    int cam_w = (int)cap.get(cv::CAP_PROP_FRAME_WIDTH);
    int cam_h = (int)cap.get(cv::CAP_PROP_FRAME_HEIGHT);
    fprintf(stderr, "[Camera] Resolution: %dx%d\n", cam_w, cam_h);

    // 创建可缩放的显示窗口（默认 1280x720，可手动拖拽放大）
    if (show_display) {
        cv::namedWindow("YOLOv5 (Loongson)", cv::WINDOW_NORMAL);
        cv::resizeWindow("YOLOv5 (Loongson)", cam_w, cam_h);
    }

    fprintf(stderr, "[Camera] Display: %s | Save: %s\n",
            show_display?"ON":"OFF", save_video?"ON":"OFF");
    fprintf(stderr, "============================================\n");

    fprintf(stderr, "[Loading] Loading YOLOv5 model...\n");
    YOLOv5Detector detector;
    if (detector.load_model() != 0) { cap.release(); return -1; }
    fprintf(stderr, "[Loading] Model ready.\n\n");
    fprintf(stderr, "Press 'q' to quit, 's' to save screenshot.\n\n");

    cv::VideoWriter vid_writer;
    if (save_video) {
        int fourcc = cv::VideoWriter::fourcc('m','p','4','v');
        vid_writer.open(output_path?output_path:"camera_output.mp4",
                        fourcc, 15.0, cv::Size(cam_w, cam_h));
    }

    double fps_display = 0.0;
    int frame_index = 0;
    char screenshot_name[256];

    while (1) {
        cv::Mat frame;
        cap >> frame;
        if (frame.empty()) { usleep(10000); continue; }

        // TCP auto-reconnect every 30 frames if disconnected
        if (frame_index % 30 == 0 && tcp_sock < 0) {
            tcp_sock = tcp_connect(TCP_PC_IP, TCP_PORT);
        }

        double t0 = get_time_sec();
        std::vector<Object> objects;
        detector.detect(frame, objects);
        double t_detect = get_time_sec();

        if (!objects.empty()) {
            draw_boxes(frame, objects);
            send_detections(objects, 0);  // 0 = camera mode (silent)
        }

        // FPS overlay
        {
            char fps_text[64];
            double elapsed = t_detect - t0;
            if (elapsed > 0) fps_display = fps_display * 0.9 + (1.0/elapsed) * 0.1;
            sprintf(fps_text, "FPS: %.1f | #%d | %d det",
                    fps_display, frame_index, (int)objects.size());
            cv::Rect bar(0, 0, frame.cols, 28);
            cv::rectangle(frame, bar, cv::Scalar(0,0,0), -1);
            cv::putText(frame, fps_text, cv::Point(8,20),
                        cv::FONT_HERSHEY_SIMPLEX, 0.6, cv::Scalar(0,255,0), 2);
        }

        if (show_display) {
            cv::imshow("YOLOv5 (Loongson)", frame);
            int key = cv::waitKey(1) & 0xFF;
            if (key == 'q' || key == 27) break;
            if (key == 's') {
                snprintf(screenshot_name, sizeof(screenshot_name), "screenshot_%04d.png", frame_index);
                cv::imwrite(screenshot_name, frame);
                fprintf(stderr, "[Camera] %s saved\n", screenshot_name);
            }
        }
        if (save_video && vid_writer.isOpened()) vid_writer.write(frame);
        frame_index++;

        if (!show_display && frame_index % 30 == 0)
            fprintf(stderr, "[Camera] #%d FPS:%.1f Det:%d\n", frame_index, fps_display, (int)objects.size());
    }

    cap.release();
    if (vid_writer.isOpened()) { vid_writer.release(); fprintf(stderr, "[Save] Done.\n"); }
    if (show_display) cv::destroyAllWindows();
    fprintf(stderr, "\n[Camera] Stopped. %d frames\n", frame_index);
    return 0;
}

// ===================== Main =====================

static void print_usage(const char* prog)
{
    fprintf(stderr, "Usage:\n");
    fprintf(stderr, "  %s <image.jpg>                        # Single image detection\n", prog);
    fprintf(stderr, "  %s --camera <id>                      # Camera real-time\n", prog);
    fprintf(stderr, "  %s --camera <id> --nodisplay          # Camera, headless\n", prog);
    fprintf(stderr, "  %s --camera <id> --save [output.mp4]  # Camera + video\n", prog);
}

int main(int argc, char** argv)
{
    int camera_mode = 0, camera_id = 0, show_display = 1, save_video = 0;
    const char* image_path = NULL, *output_path = NULL;

    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--camera") == 0 && i+1 < argc) { camera_mode=1; camera_id=atoi(argv[++i]); }
        else if (strcmp(argv[i], "--nodisplay") == 0) show_display=0;
        else if (strcmp(argv[i], "--save") == 0) {
            save_video=1;
            if (i+1<argc && argv[i+1][0]!='-') output_path=argv[++i];
        } else if (argv[i][0]!='-') image_path=argv[i];
        else if (strcmp(argv[i],"--help")==0||strcmp(argv[i],"-h")==0) { print_usage(argv[0]); return 0; }
    }

    // Init UART (non-fatal, just a fallback)
    uart_init(UART_DEVICE, UART_BAUD, UART_DATABITS, UART_PARITY, UART_STOPBITS);

    // Init TCP (primary, but non-fatal — single image mode can work without it)
#if TCP_ENABLED
    tcp_sock = tcp_connect(TCP_PC_IP, TCP_PORT);
    if (tcp_sock < 0)
        fprintf(stderr, "[Init] TCP not available — detection results will NOT reach PC.\n"
                "[Init] Make sure PC Qt server is running on %s:%d\n", TCP_PC_IP, TCP_PORT);
#endif

    if (camera_mode) {
        if (show_display && getenv("DISPLAY") == NULL) {
            fprintf(stderr, "[Init] No DISPLAY, headless mode\n"); show_display=0;
        }
        int ret = run_camera(camera_id, show_display, save_video, output_path);
        tcp_disconnect();
        if (uart_fd >= 0) close(uart_fd);
        return ret;
    }

    // Single image mode
    if (!image_path) {
        fprintf(stderr, "ERROR: No image or --camera\n\n"); print_usage(argv[0]);
        tcp_disconnect();
        if (uart_fd>=0) close(uart_fd);
        return -1;
    }

    fprintf(stderr, "Loading image: %s\n", image_path);
    cv::Mat m = cv::imread(image_path, 1);
    if (m.empty()) {
        fprintf(stderr, "cv::imread %s failed\n", image_path);
        tcp_disconnect();
        if (uart_fd>=0) close(uart_fd);
        return -1;
    }
    fprintf(stderr, "Image size: %dx%d\n", m.cols, m.rows);

    YOLOv5Detector detector;
    if (detector.load_model() != 0) {
        fprintf(stderr, "FATAL: Model load failed\n");
        tcp_disconnect();
        if (uart_fd>=0) close(uart_fd);
        return -1;
    }

    std::vector<Object> objects;
    detector.detect(m, objects);
    detect_and_draw_single(m, objects);

    tcp_disconnect();
    if (uart_fd >= 0) close(uart_fd);
    return 0;
}
