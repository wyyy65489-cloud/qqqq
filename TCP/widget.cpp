#include "widget.h"
#include "ui_widget.h"

#include <QDateTime>
#include <QMessageBox>
#include <QTextCursor>
#include <QCheckBox>
#include <QFile>
#include <QFileInfo>
#include <QMimeDatabase>
#include <QUrl>
#include <QJsonObject>
#include <QJsonArray>
#include <QJsonDocument>
#include <QNetworkRequest>

Widget::Widget(QWidget *parent)
    : QWidget(parent)
    , ui(new Ui::Widget)
    , m_server(nullptr)
    , m_espSocket(nullptr)
    , m_espReconnectTimer(nullptr)
    , m_httpServer(nullptr)
    , m_ossEnabled(true)
    , m_ossEndpoint(QStringLiteral("oss-cn-beijing.aliyuncs.com"))
    , m_ossBucket(QStringLiteral("pingpingwuqi"))
    , m_ossAccessKeyId(QStringLiteral(""))
    , m_ossAccessKeySecret(QStringLiteral(""))
    , m_networkManager(nullptr)
    , m_uploadEnabled(false)
    , m_ossStopped(false)
{
    ui->setupUi(this);

    ui->btnSend->setEnabled(false);
    ui->editMessage->setEnabled(false);

    // 初始化甲骨文拼音→汉字映射表
    initJiaguwenMap();

    // 初始化云上传 (阿里云)
    m_networkManager = new QNetworkAccessManager(this);
    m_cloudApiUrl = QStringLiteral("http://localhost:5000/api/detections");
    m_deviceId = QStringLiteral("2k1000-lab-01");

    // 云配置 UI 控件绑定 (Flask API)
    connect(ui->checkCloudUpload, &QCheckBox::toggled, this, [this](bool checked) {
        m_uploadEnabled = checked;
    });
    connect(ui->editCloudUrl, &QLineEdit::textChanged, this, [this](const QString &text) {
        m_cloudApiUrl = text;
    });
    connect(ui->editDeviceId, &QLineEdit::textChanged, this, [this](const QString &text) {
        m_deviceId = text;
    });

    // OSS 配置 UI 控件绑定 (阿里云 OSS 直传)
    ui->editOssEndpoint->setText(m_ossEndpoint);
    ui->editOssBucket->setText(m_ossBucket);
    ui->editOssAK->setText(m_ossAccessKeyId);
    ui->editOssSK->setText(m_ossAccessKeySecret);
    connect(ui->checkOssUpload, &QCheckBox::toggled, this, [this](bool checked) {
        m_ossEnabled = checked;
    });
    connect(ui->editOssEndpoint, &QLineEdit::textChanged, this, [this](const QString &text) {
        m_ossEndpoint = text;
    });
    connect(ui->editOssBucket, &QLineEdit::textChanged, this, [this](const QString &text) {
        m_ossBucket = text;
    });
    connect(ui->editOssAK, &QLineEdit::textChanged, this, [this](const QString &text) {
        m_ossAccessKeyId = text;
    });
    connect(ui->editOssSK, &QLineEdit::textChanged, this, [this](const QString &text) {
        m_ossAccessKeySecret = text;
    });

    // ESP32 重连定时器 (每3秒尝试)
    m_espReconnectTimer = new QTimer(this);
    connect(m_espReconnectTimer, &QTimer::timeout,
            this, &Widget::connectToEsp32);

    status("就绪 — 请点击「启动服务」等待龙芯2K1000连接");
    status(QString("已加载 %1 个甲骨文字符映射").arg(m_jiaguwenMap.size()));
}

Widget::~Widget()
{
    m_ossStopped = true;
    m_espReconnectTimer->stop();

    // 取消所有在途 OSS 请求
    for (QNetworkReply *r : m_ossReplies) {
        r->abort();
    }
    m_ossReplies.clear();

    if (m_espSocket) {
        m_espSocket->disconnectFromHost();
        delete m_espSocket;
    }

    stopHttpServer();

    if (m_server) {
        m_server->close();
        for (QTcpSocket *sock : m_clients) {
            sock->disconnectFromHost();
            sock->deleteLater();
        }
        m_clients.clear();
    }
    delete ui;
}

// ==================== 甲骨文映射表初始化 ====================

void Widget::initJiaguwenMap()
{
    // 22个YOLOv5检测类别 → {汉字, detail.html#id, OSS图片路径列表}

    m_jiaguwenMap["jin"]   = {"今", "jin_char", {
        "2/jin/G_0137_後2.35.8合4606.png",
        "2/jin/G_0137_後2.5.3合3523賓組.png",
        "2/jin/G_0137_鐵110.4合6038賓組.png",
        "2/jin/G_0137_燕125合11649.png"}};

    m_jiaguwenMap["hu"]    = {"虎", "hu", {
        "2/hu/G_0108_坊間4.94.png",
        "2/hu/G_0108_甲骨文0.png",
        "2/hu/G_0108_戩11.11合6227.png",
        "2/hu/G_0108_京津2224合4192賓組.png",
        "2/hu/G_0108_前4.17.4合36173.png",
        "3/hu/G_0108_坊間4.94.png",
        "3/hu/G_0108_甲骨文0.png",
        "3/hu/G_0108_戩11.11合6227.png",
        "3/hu/G_0108_京津2224合4192賓組.png",
        "3/hu/G_0108_前4.17.4合36173.png"}};

    m_jiaguwenMap["zhong"] = {"众", "zhong", {
        "1/zhong/G_1152_掇2.168合26886.png",
        "1/zhong/G_1152_甲骨文0.png",
        "1/zhong/G_1152_續2.28.5合1賓組.png",
        "1/zhong/G_1152_續3.37.1合67賓組.png",
        "1/zhong/G_1152_鄴3下.34.9合66賓組.png",
        "1/zhong/H_1152_60080_2.png",
        "2/zhong/G_1152_掇2.168合26886.png",
        "2/zhong/G_1152_甲骨文0.png",
        "2/zhong/G_1152_續2.28.5合1賓組.png",
        "2/zhong/G_1152_續3.37.1合67賓組.png",
        "2/zhong/G_1152_鄴3下.34.9合66賓組.png",
        "2/zhong/H_1152_60080_2.png",
        "3/zhong/G_1152_掇2.168合26886.png",
        "3/zhong/G_1152_甲骨文0.png",
        "3/zhong/G_1152_續2.28.5合1賓組.png",
        "3/zhong/G_1152_續3.37.1合67賓組.png",
        "3/zhong/G_1152_鄴3下.34.9合66賓組.png",
        "3/zhong/H_1152_60080_2.png",
        "5/zhong/G_1152_掇2.168合26886.png",
        "5/zhong/G_1152_甲骨文0.png",
        "5/zhong/G_1152_續2.28.5合1賓組.png",
        "5/zhong/G_1152_續3.37.1合67賓組.png",
        "5/zhong/G_1152_鄴3下.34.9合66賓組.png",
        "5/zhong/H_1152_60080_2.png"}};

    m_jiaguwenMap["ren"]   = {"人", "ren", {
        "1/ren/G_0135_甲2940合18901.png",
        "1/ren/G_0135_甲792合27018.png",
        "1/ren/H_0135_60000_14.png",
        "1/ren/H_0135_60000_16.png",
        "1/ren/H_0135_60000_5.png",
        "2/ren/G_0135_甲2940合18901.png",
        "2/ren/G_0135_甲792合27018.png",
        "2/ren/H_0135_60000_14.png",
        "2/ren/H_0135_60000_16.png",
        "2/ren/H_0135_60000_5.png",
        "3/ren/G_0135_甲2940合18901.png",
        "3/ren/G_0135_甲792合27018.png",
        "3/ren/H_0135_60000_14.png",
        "3/ren/H_0135_60000_16.png",
        "3/ren/H_0135_60000_5.png",
        "4/ren/G_0135_甲2940合18901.png",
        "4/ren/G_0135_甲792合27018.png",
        "4/ren/H_0135_60000_14.png",
        "4/ren/H_0135_60000_16.png",
        "4/ren/H_0135_60000_5.png",
        "5/ren/G_0135_甲2940合18901.png",
        "5/ren/G_0135_甲792合27018.png",
        "5/ren/H_0135_60000_14.png",
        "5/ren/H_0135_60000_16.png",
        "5/ren/H_0135_60000_5.png"}};

    m_jiaguwenMap["bu"]    = {"卜", "bu", {
        "2/bu/G_0898_甲骨文.png",
        "2/bu/G_0898_師友1.72.png",
        "2/bu/G_0898_拾7.13合13463.png",
        "2/bu/G_0898_乙154合20761.png",
        "2/bu/G_0898_乙811合11274賓組.png",
        "4/bu/G_0898_甲骨文.png",
        "4/bu/G_0898_師友1.72.png",
        "4/bu/G_0898_拾7.13合13463.png",
        "4/bu/G_0898_乙154合20761.png",
        "4/bu/G_0898_乙811合11274賓組.png"}};

    m_jiaguwenMap["da"]    = {"大", "da", {
        "1/da/G_0427_後1.5.1合1474賓組.png",
        "1/da/G_0427_甲骨文0.png",
        "1/da/G_0427_拾7.13合13463.png",
        "1/da/G_0427_乙2494合3216賓組.png",
        "1/da/X_0427_4787_2.png",
        "5/da/G_0427_後1.5.1合1474賓組.png",
        "5/da/G_0427_甲骨文0.png",
        "5/da/G_0427_拾7.13合13463.png",
        "5/da/G_0427_乙2494合3216賓組.png",
        "5/da/X_0427_4787_2.png"}};

    m_jiaguwenMap["ling"]  = {"令", "ling", {
        "1/ling/G_0141_燕290合428賓組.png",
        "1/ling/H_0141_60199_1.png",
        "1/ling/H_0141_60199_7.png",
        "1/ling/X_0141_4230_2.png",
        "5/ling/G_0141_燕290合428賓組.png",
        "5/ling/H_0141_60199_1.png",
        "5/ling/H_0141_60199_7.png",
        "5/ling/X_0141_4230_2.png"}};

    m_jiaguwenMap["ri"]    = {"日", "ri", {
        "1/ri/G_0803_甲2907合19946𠂤組.png",
        "1/ri/G_0803_甲933合7154.png",
        "1/ri/G_0803_前5.30.3合1824賓組.png",
        "1/ri/G_0803_乙7673反合9810反賓組.png",
        "1/ri/X_0803_2303_1.png"}};

    m_jiaguwenMap["xie"]   = {"协", "xie", {
        "1/xie/H_0250_61371_1.png",
        "1/xie/H_0250_61371_18.png",
        "1/xie/H_0250_61371_19.png",
        "1/xie/H_0250_61371_9.png"}};

    m_jiaguwenMap["tian"]  = {"田", "tian", {
        "1/tian/G_1084_後1.14.2合29251.png",
        "1/tian/G_1084_後1.21.5合32217歷組.png",
        "1/tian/H_1084_60C37_4.png",
        "1/tian/H_1084_60C37_5.png",
        "1/tian/X_1084_6138_3.png",
        "1/tian/X_1084_6138_4.png"}};

    m_jiaguwenMap["qi"]    = {"其", "qi", {
        "1/qi/G_0206_乙7672(甲).png",
        "1/qi/X_0206_2256_4.png",
        "1/qi/X_0206_2259_2.png",
        "1/qi/X_0206_2262_3.png",
        "1/qi/X_0206_2262_4.png"}};

    m_jiaguwenMap["shou"]  = {"受", "shou", {
        "1/shou/G_0311_後1.18.3合6520.png",
        "1/shou/G_0311_甲2752合36524黃組.png",
        "1/shou/G_0311_寧滬1.205合27421.png",
        "1/shou/G_0311_前3.30.6合9664.png",
        "1/shou/X_0311_2078_3.png",
        "1/shou/X_0311_2079_2.png"}};

    m_jiaguwenMap["nian"]  = {"年", "nian", {
        "1/nian/G_0621_甲骨文0.png",
        "1/nian/H_0621_6080A_18.png",
        "1/nian/H_0621_6080A_5.png",
        "1/nian/H_0621_6080A_7.png",
        "1/nian/X_0621_3449_4.png"}};

    m_jiaguwenMap["yue"]   = {"月", "yue", {
        "1/yue/G_0816_甲616合30014無名組.png",
        "1/yue/G_0816_林1.27.17合12949.png",
        "1/yue/H_0816_605E1_14.png",
        "1/yue/H_0816_605E1_6.png"}};

    m_jiaguwenMap["zhen"]  = {"朕", "zhen", {
        "3/zhen/H_1438_6159C_12.png",
        "3/zhen/H_1438_6159C_15.png",
        "3/zhen/H_1438_6159C_9.png",
        "3/zhen/X_1438_1648_2.png",
        "4/zhen/H_1438_6159C_12.png",
        "4/zhen/H_1438_6159C_15.png",
        "4/zhen/H_1438_6159C_9.png",
        "4/zhen/X_1438_1648_2.png",
        "5/zhen/H_1438_6159C_12.png",
        "5/zhen/H_1438_6159C_15.png",
        "5/zhen/H_1438_6159C_9.png",
        "5/zhen/X_1438_1648_2.png"}};

    m_jiaguwenMap["xi"]    = {"夕", "xi", {
        "3/xi/G_1502_甲骨文.png",
        "3/xi/G_1502_甲骨文0.png",
        "3/xi/H_1502_60F71_12.png",
        "3/xi/H_1502_60F71_13.png"}};

    m_jiaguwenMap["zheng"] = {"征", "zheng", {
        "3/zheng/G_1034_掇2.63合9495賓組.png",
        "3/zheng/G_1034_後2.20.5合17389.png",
        "3/zheng/X_1034_2085_1.png",
        "3/zheng/X_1034_2090_4.png"}};

    m_jiaguwenMap["zi"]    = {"子", "zi", {
        "5/zi/G_0508_甲2903(甲).png",
        "5/zi/G_0508_甲骨文.png",
        "5/zi/G_0508_甲骨文0.png",
        "5/zi/H_0508_602DB_3.png",
        "5/zi/X_0508_6551_4.png"}};

    m_jiaguwenMap["nan"]   = {"男", "nan", {
        "5/nan/G_0277_柏18合2018.png",
        "5/nan/G_0277_後2.3.16合34149歷組.png",
        "5/nan/G_0277_京津530合24429.png",
        "5/nan/G_0277_鐵115.3合24147出組.png"}};

    m_jiaguwenMap["wang"]  = {"王", "wang", {
        "4/wang/G_1070_掇2.213.png",
        "4/wang/G_1070_甲骨文.png",
        "4/wang/G_1070_鐵132.1合5079.png",
        "4/wang/G_1070_鐵198.4合2740.png",
        "5/wang/G_1070_掇2.213.png",
        "5/wang/G_1070_甲骨文.png",
        "5/wang/G_1070_鐵132.1合5079.png",
        "5/wang/G_1070_鐵198.4合2740.png"}};

    m_jiaguwenMap["hai"]   = {"亥", "hai", {
        "4/hai/H_0129_614C9_11.png",
        "4/hai/H_0129_614C9_12.png"}};

    m_jiaguwenMap["kui"]   = {"夔", "kui", {
        "4/kui/G_1113_鐵112.3(甲).png",
        "4/kui/H_1113_61483_15.png",
        "4/kui/H_1113_61483_16.png",
        "4/kui/X_1113_6535_3.png"}};
}

// ==================== 构造详情页超链接 ====================

QString Widget::makeDetailUrl(const QString &detailId) const
{
    // 甲骨文释读网站部署在 GitHub Pages
    return QString("https://wyyy65489-cloud.github.io/oracle-bone/detail.html#%1").arg(detailId);
}

// ==================== 云上传 (阿里云) ====================

void Widget::uploadToCloud(const QString &pinyin, const QString &character,
                           double confidence, double x, double y, double w, double h)
{
    if (!m_uploadEnabled || m_cloudApiUrl.isEmpty())
        return;

    // 构造 JSON
    QJsonObject bbox;
    bbox["x"] = x;
    bbox["y"] = y;
    bbox["w"] = w;
    bbox["h"] = h;

    QJsonObject json;
    json["device_id"]  = m_deviceId;
    json["character"]  = character;
    json["pinyin"]     = pinyin;
    json["confidence"] = confidence;
    json["bbox"]       = bbox;
    json["timestamp"]  = QDateTime::currentDateTime().toString(Qt::ISODateWithMs);
    if (m_jiaguwenMap.contains(pinyin)) {
        const JiaguwenInfo &info = m_jiaguwenMap[pinyin];
        json["detail_url"] = makeDetailUrl(info.detailId);
        QJsonArray images;
        QString baseUrl = QString("https://%1.%2")
                          .arg(m_ossBucket, m_ossEndpoint);
        for (const QString& path : info.ossImages) {
            images.append(baseUrl + "/" + path);
        }
        json["oss_images"] = images;
    }

    QByteArray body = QJsonDocument(json).toJson(QJsonDocument::Compact);

    // 构造 HTTP POST 请求
    QUrl url(m_cloudApiUrl);
    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");
    request.setTransferTimeout(5000);  // 5秒超时，不阻塞

    QNetworkReply *reply = m_networkManager->post(request, body);

    // 异步处理响应（不阻塞主线程）
    connect(reply, &QNetworkReply::finished, this, [reply, this]() {
        if (reply->error() == QNetworkReply::NoError) {
            // 上传成功（静默，避免刷屏）
            // status("云上传成功");
        } else {
            // 上传失败，记录但不影响主流程
            status(QString("云上传失败: %1").arg(reply->errorString()));
        }
        reply->deleteLater();
    });
}

// ==================== 阿里云 OSS 直传 ====================

// OSS 上传超时与重试配置
static constexpr int OSS_TIMEOUT_MS  = 20000;   // 单次请求超时 20 秒
static constexpr int OSS_MAX_RETRIES = 2;        // 最多重试 2 次（总共 3 次尝试）
static constexpr int OSS_RETRY_DELAY_MS = 2000;  // 重试间隔 2 秒

// 图片拷贝任务上下文（串行排队，逐个上传）
struct OssCopyQueue {
    QString dstFolder;
    QStringList paths;
    int index = 0;
};

QString Widget::generateOssSignature(const QString &verb, const QString &contentType,
                                     const QString &date, const QString &resource,
                                     const QString &ossHeaders) const
{
    // OSS Authorization 签名算法
    // StringToSign = VERB + "\n" + Content-MD5 + "\n" + Content-Type + "\n" + Date + "\n"
    //              + CanonicalizedOSSHeaders + CanonicalizedResource
    QString stringToSign = verb + "\n"
                         + "\n"           // Content-MD5 (empty)
                         + contentType + "\n"
                         + date + "\n"
                         + ossHeaders     // CanonicalizedOSSHeaders (e.g. x-oss-copy-source:/bucket/src)
                         + resource;      // CanonicalizedResource = /bucket/object

    QByteArray secret = m_ossAccessKeySecret.toUtf8();
    QByteArray data   = stringToSign.toUtf8();
    QByteArray hmac   = QMessageAuthenticationCode::hash(
                            data, secret, QCryptographicHash::Sha1).toBase64();

    return QString::fromUtf8(hmac);
}

// 发起一次 OSS 图片拷贝（带重试），成功则启动下一个，失败则重试或跳过进入下一个
void Widget::ossCopyOneImage(QSharedPointer<OssCopyQueue> q, int retriesLeft)
{
    if (m_ossStopped || !q || q->index >= q->paths.size())
        return;  // 服务已停止 或 全部完成

    const QString &imgPath = q->paths[q->index];
    QString srcResource = QString("/%1/%2").arg(m_ossBucket, imgPath);
    QString imgFileName = imgPath.section('/', -1);
    QString dstObject   = q->dstFolder + "/" + imgFileName;
    QString dstResource = QString("/%1/%2").arg(m_ossBucket, dstObject);

    QString dateGMT = QDateTime::currentDateTimeUtc()
                      .toString("ddd, dd MMM yyyy hh:mm:ss") + " GMT";
    QString ossHeaders = QString("x-oss-copy-source:%1\n").arg(srcResource);

    QString signature = generateOssSignature("PUT", QString(), dateGMT,
                                              dstResource, ossHeaders);
    QString auth = QString("OSS %1:%2").arg(m_ossAccessKeyId, signature);

    QString urlStr = QString("https://%1.%2/%3")
                     .arg(m_ossBucket, m_ossEndpoint, dstObject);

    QUrl url(urlStr);
    QNetworkRequest req(url);
    req.setRawHeader("Date", dateGMT.toUtf8());
    req.setRawHeader("Authorization", auth.toUtf8());
    req.setRawHeader("x-oss-copy-source", srcResource.toUtf8());
    req.setTransferTimeout(OSS_TIMEOUT_MS);

    QNetworkReply *reply = m_networkManager->put(req, QByteArray());
    connect(reply, &QNetworkReply::finished, this, [this, reply, q, retriesLeft]() {
        if (reply->error() == QNetworkReply::NoError) {
            // 成功 → 下一个
            reply->deleteLater();
            q->index++;
            if (q->index < q->paths.size()) {
                ossCopyOneImage(q, OSS_MAX_RETRIES);
            }
        } else if (retriesLeft > 0) {
            // 失败但可重试 → 重新生成签名再试
            reply->deleteLater();
            QTimer::singleShot(OSS_RETRY_DELAY_MS, this, [this, q, retriesLeft]() {
                ossCopyOneImage(q, retriesLeft - 1);
            });
        } else {
            // 重试耗尽 → 静默跳过，继续下一个
            reply->deleteLater();
            q->index++;
            if (q->index < q->paths.size()) {
                ossCopyOneImage(q, OSS_MAX_RETRIES);
            }
        }
    });

    // 追踪活跃请求，以便停止服务时取消
    if (!m_ossStopped) {
        m_ossReplies.append(reply);
        connect(reply, &QNetworkReply::destroyed, this, [this, reply]() {
            m_ossReplies.removeAll(reply);
        });
    }
}

// 上传 result.json（带重试）
void Widget::ossPutJson(const QString &objectName, const QByteArray &jsonBody, int retriesLeft)
{
    if (m_ossStopped) return;
    QString resource = QString("/%1/%2").arg(m_ossBucket, objectName);
    QString dateGMT = QDateTime::currentDateTimeUtc()
                      .toString("ddd, dd MMM yyyy hh:mm:ss") + " GMT";
    QString contentType = QStringLiteral("application/json");

    QString signature = generateOssSignature("PUT", contentType, dateGMT, resource);
    QString auth = QString("OSS %1:%2").arg(m_ossAccessKeyId, signature);

    QString urlStr = QString("https://%1.%2/%3")
                     .arg(m_ossBucket, m_ossEndpoint, objectName);

    QUrl url(urlStr);
    QNetworkRequest req(url);
    req.setHeader(QNetworkRequest::ContentTypeHeader, contentType);
    req.setRawHeader("Date", dateGMT.toUtf8());
    req.setRawHeader("Authorization", auth.toUtf8());
    req.setTransferTimeout(OSS_TIMEOUT_MS);

    QNetworkReply *reply = m_networkManager->put(req, jsonBody);
    connect(reply, &QNetworkReply::finished, this, [this, reply, objectName, jsonBody, retriesLeft]() {
        if (reply->error() == QNetworkReply::NoError) {
            reply->deleteLater();
        } else if (retriesLeft > 0) {
            reply->deleteLater();
            QTimer::singleShot(OSS_RETRY_DELAY_MS, this, [this, objectName, jsonBody, retriesLeft]() {
                ossPutJson(objectName, jsonBody, retriesLeft - 1);
            });
        } else {
            // 重试耗尽 → 静默放弃
            reply->deleteLater();
        }
    });

    if (!m_ossStopped) {
        m_ossReplies.append(reply);
        connect(reply, &QNetworkReply::destroyed, this, [this, reply]() {
            m_ossReplies.removeAll(reply);
        });
    }
}

void Widget::uploadToOss(const QString &pinyin, const QString &character,
                         double confidence, double x, double y, double w, double h)
{
    if (m_ossStopped) return;
    if (!m_ossEnabled || m_ossEndpoint.isEmpty() || m_ossBucket.isEmpty())
        return;
    if (m_ossAccessKeyId.isEmpty() || m_ossAccessKeySecret.isEmpty())
        return;

    QDateTime now = QDateTime::currentDateTime();

    // ====== 1. 收集图片路径 ======
    QStringList imgPaths;
    if (m_jiaguwenMap.contains(pinyin)) {
        imgPaths = m_jiaguwenMap[pinyin].ossImages;
    }

    // ====== 2. 构造 JSON ======
    QJsonObject bbox;
    bbox["x"] = x; bbox["y"] = y; bbox["w"] = w; bbox["h"] = h;

    QJsonObject json;
    json["device_id"]  = m_deviceId;
    json["character"]  = character;
    json["pinyin"]     = pinyin;
    json["confidence"] = confidence;
    json["bbox"]       = bbox;
    json["timestamp"]  = now.toString(Qt::ISODateWithMs);
    json["image_count"] = imgPaths.size();

    if (m_jiaguwenMap.contains(pinyin)) {
        json["detail_url"] = makeDetailUrl(m_jiaguwenMap[pinyin].detailId);
    }

    QByteArray jsonBody = QJsonDocument(json).toJson(QJsonDocument::Compact);

    // ====== 3. 文件夹路径 ======
    QString datePath = now.toString("yyyy-MM-dd");
    QString folderName = QString("%1_%2").arg(pinyin).arg(now.toMSecsSinceEpoch());
    QString folderPrefix = QString("detections/%1/%2").arg(datePath, folderName);

    // ====== 4. 上传 result.json（带重试） ======
    QString objectName = folderPrefix + "/result.json";
    ossPutJson(objectName, jsonBody, OSS_MAX_RETRIES);

    // ====== 5. 串行拷贝甲骨文图片（逐个排队，带重试） ======
    if (!imgPaths.isEmpty()) {
        auto queue = QSharedPointer<OssCopyQueue>::create();
        queue->dstFolder = folderPrefix;
        queue->paths     = imgPaths;
        queue->index     = 0;
        ossCopyOneImage(queue, OSS_MAX_RETRIES);
    }
}

// ==================== 处理检测结果 ====================

void Widget::parseDetectionLine(const QString &line)
{
    // 解析格式: jin,0.8523,100.5,200.3,50.2,60.1
    QString trimmed = line.trimmed();
    if (trimmed.isEmpty() || trimmed.startsWith('#'))
        return;

    QStringList parts = trimmed.split(',');
    if (parts.size() != 6)
        return;

    QString pinyin  = parts[0].trimmed();
    double conf     = parts[1].toDouble();
    double x        = parts[2].toDouble();
    double y        = parts[3].toDouble();
    double w        = parts[4].toDouble();
    double h        = parts[5].toDouble();

    // 查找对应甲骨文汉字
    QString displayChar;
    QString detailUrl;
    QString charColor = "#333";

    if (m_jiaguwenMap.contains(pinyin)) {
        const JiaguwenInfo &info = m_jiaguwenMap[pinyin];
        displayChar = info.character;
        detailUrl   = makeDetailUrl(info.detailId);
        charColor   = "#8B4513";
    } else {
        displayChar = QString("? (%1)").arg(pinyin);
        charColor   = "#999";
    }

    // 置信度颜色
    QString confColor;
    if (conf >= 0.80)
        confColor = "#4CAF50";
    else if (conf >= 0.50)
        confColor = "#FF9800";
    else
        confColor = "#F44336";

    // 构造HTML富文本
    QString timestamp = QDateTime::currentDateTime().toString("hh:mm:ss");
    QString html;

    if (!detailUrl.isEmpty()) {
        // 有详情页链接 → 甲骨文汉字可点击
        html = QString(
            "<div style='margin:8px 0; padding:12px 14px; background:#FFF8F0; "
            "border-left:4px solid #8B4513; border-radius:6px;'>"
            "<span style='color:#aaa; font-size:9pt;'>[%1]</span> "
            "<span style='font-size:9pt; color:#888;'>检测到 </span>"
            "<a href='%2' style='font-size:28pt; font-weight:bold; "
            "color:%3; text-decoration:none; font-family:KaiTi,STKaiti,serif;' "
            "title='点击查看「%4」的甲骨文详细释读'>%4</a>"
            "<span style='font-size:9pt; color:#888; margin-left:6px;'>(%5)</span>"
            "<br>"
            "<span style='font-size:9pt;'>置信度: <b style='color:%6;'>%7%</b>"
            " &nbsp;|&nbsp; 位置: (%8, %9) &nbsp;|&nbsp; 大小: %10×%11</span>"
            "<br>"
            "<a href='%2' style='font-size:8pt; color:#2196F3;'>"
            "📜 点击查看「%4」的甲骨文详细释读 →</a>"
            "</div>"
        ).arg(timestamp, detailUrl, charColor,
              displayChar, pinyin,
              confColor)
         .arg(conf * 100, 0, 'f', 1)
         .arg(x, 0, 'f', 1).arg(y, 0, 'f', 1)
         .arg(w, 0, 'f', 1).arg(h, 0, 'f', 1);
    } else {
        // 无详情页 → 仅显示文字
        html = QString(
            "<div style='margin:8px 0; padding:12px 14px; background:#F5F5F5; "
            "border-left:4px solid #999; border-radius:6px;'>"
            "<span style='color:#aaa; font-size:9pt;'>[%1]</span> "
            "<span style='font-size:28pt; font-weight:bold; color:%2; "
            "font-family:KaiTi,STKaiti,serif;'>%3</span>"
            "<span style='font-size:9pt; color:#888; margin-left:6px;'>(%4)</span>"
            "<br>"
            "<span style='font-size:9pt;'>置信度: <b style='color:%5;'>%6%</b>"
            " &nbsp;|&nbsp; 位置: (%7, %8) &nbsp;|&nbsp; 大小: %9×%10</span>"
            "</div>"
        ).arg(timestamp, charColor,
              displayChar, pinyin,
              confColor)
         .arg(conf * 100, 0, 'f', 1)
         .arg(x, 0, 'f', 1).arg(y, 0, 'f', 1)
         .arg(w, 0, 'f', 1).arg(h, 0, 'f', 1);
    }

    // 追加到甲骨文显示区
    QTextBrowser *browser = ui->textJiaguwen;
    QTextCursor cursor = browser->textCursor();
    cursor.movePosition(QTextCursor::End);
    cursor.insertHtml(html);
    cursor.insertHtml("<hr style='border:none; border-top:1px dashed #e8d8c0;'>");
    browser->moveCursor(QTextCursor::End);

    // 上传到阿里云
    uploadToCloud(pinyin, displayChar, conf, x, y, w, h);
    uploadToOss(pinyin, displayChar, conf, x, y, w, h);
}

// ==================== UI 槽函数 ====================

void Widget::on_btnStartStop_clicked()
{
    if (m_server && m_server->isListening()) {
        // —— 停止服务 ——
        setServerRunning(false);
        m_espReconnectTimer->stop();

        // 取消所有在途 OSS 请求，防止后续超时刷屏
        m_ossStopped = true;
        for (QNetworkReply *r : m_ossReplies) {
            r->abort();
        }
        m_ossReplies.clear();

        if (m_espSocket) {
            m_espSocket->disconnectFromHost();
        }

        for (QTcpSocket *sock : m_clients) {
            if (sock->state() == QAbstractSocket::ConnectedState) {
                sock->write("服务器已停止。");
                sock->flush();
            }
            sock->disconnectFromHost();
        }

        m_server->close();
        stopHttpServer();
        status("服务已停止");
    } else {
        // —— 启动服务 ——
        m_ossStopped = false;
        if (!m_server) {
            m_server = new QTcpServer(this);
            connect(m_server, &QTcpServer::newConnection,
                    this, &Widget::onNewConnection);
        }

        quint16 port = static_cast<quint16>(ui->spinPort->value());
        if (m_server->listen(QHostAddress::Any, port)) {
            setServerRunning(true);
            status(QString("服务已启动 — 端口 %1").arg(port));

            // 启动 HTTP 静态文件服务器
            startHttpServer();

            // 自动连接 ESP32
            m_espReconnectTimer->start(3000);
            connectToEsp32();
        } else {
            QMessageBox::warning(this, "启动失败",
                QString("无法监听端口 %1：%2").arg(port).arg(m_server->errorString()));
        }
    }
}

void Widget::on_btnSend_clicked()
{
    QString msg = ui->editMessage->text().trimmed();
    if (msg.isEmpty())
        return;

    if (m_clients.isEmpty()) {
        QMessageBox::information(this, "提示", "暂无已连接的客户端。");
        return;
    }

    // 广播给所有客户端
    for (QTcpSocket *sock : m_clients) {
        if (sock->state() == QAbstractSocket::ConnectedState) {
            sock->write(msg.toUtf8());
            sock->flush();
        }
    }
    status(QString("已发送 → %1 个客户端: %2").arg(m_clients.size()).arg(msg));
    ui->editMessage->clear();
}

void Widget::on_btnClear_clicked()
{
    ui->textJiaguwen->clear();
    ui->textJiaguwen->setHtml(
        "<div style='text-align:center; padding:4rem 2rem;'>"
        "<div style='font-size:4rem; margin-bottom:1rem;'>🏺</div>"
        "<p style='font-size:1.2rem; color:#8B4513; font-family:KaiTi,STKaiti,serif;'>已清空</p>"
        "<p style='font-size:0.85rem; color:#999; margin-top:0.8rem;'>等待新的检测数据…</p>"
        "</div>"
    );
}

void Widget::on_editMessage_returnPressed()
{
    on_btnSend_clicked();
}

// ==================== TCP 服务端槽函数 ====================

void Widget::onNewConnection()
{
    while (m_server->hasPendingConnections()) {
        QTcpSocket *sock = m_server->nextPendingConnection();
        m_clients.append(sock);

        connect(sock, &QTcpSocket::readyRead,
                this, &Widget::onReadyRead);
        connect(sock, &QTcpSocket::disconnected,
                this, &Widget::onClientDisconnected);

        status(QString("客户端已连接: %1:%2")
            .arg(sock->peerAddress().toString())
            .arg(sock->peerPort()));
    }
}

void Widget::onReadyRead()
{
    QTcpSocket *sock = qobject_cast<QTcpSocket *>(sender());
    if (!sock) return;

    QByteArray data = sock->readAll();
    QString msg = QString::fromUtf8(data);
    QString trimmed = msg.trimmed();

    // 解析2K1000发来的检测结果
    QStringList lines = msg.split('\n', Qt::SkipEmptyParts);
    for (const QString &line : lines) {
        QString t = line.trimmed();
        if (t.isEmpty() || t.startsWith('#'))
            continue;
        parseDetectionLine(t);
    }
}

void Widget::onClientDisconnected()
{
    QTcpSocket *sock = qobject_cast<QTcpSocket *>(sender());
    if (!sock) return;

    status(QString("客户端断开: %1:%2")
        .arg(sock->peerAddress().toString())
        .arg(sock->peerPort()));

    m_clients.removeAll(sock);
    sock->deleteLater();
}

// ==================== ESP32 直连 ====================

void Widget::connectToEsp32()
{
    const QString espIp   = "10.118.58.1";
    const quint16 espPort = 8888;

    if (m_espSocket && m_espSocket->state() == QAbstractSocket::ConnectedState) {
        m_espReconnectTimer->stop();
        return;
    }

    if (!m_espSocket) {
        m_espSocket = new QTcpSocket(this);
        connect(m_espSocket, &QTcpSocket::connected,
                this, &Widget::onEspConnected);
        connect(m_espSocket, &QTcpSocket::disconnected,
                this, &Widget::onEspDisconnected);
        connect(m_espSocket, &QTcpSocket::readyRead,
                this, &Widget::onEspReadyRead);
    }

    m_espSocket->connectToHost(espIp, espPort);
}

void Widget::onEspConnected()
{
    m_espReconnectTimer->stop();
    status(QString("ESP32 已连接 (%1:%2)")
        .arg(m_espSocket->peerAddress().toString())
        .arg(m_espSocket->peerPort()));
}

void Widget::onEspDisconnected()
{
    status("ESP32 断开，3秒后自动重连…");
    m_espReconnectTimer->start(3000);
}

void Widget::onEspReadyRead()
{
    QByteArray data = m_espSocket->readAll();
    QString msg = QString::fromUtf8(data);

    QStringList lines = msg.split('\n', Qt::SkipEmptyParts);
    for (const QString &line : lines) {
        QString trimmed = line.trimmed();
        if (trimmed.isEmpty() || trimmed.startsWith('#'))
            continue;
        parseDetectionLine(trimmed);
    }
}

// ==================== 辅助函数 ====================

void Widget::status(const QString &msg)
{
    // 在甲骨文面板底部插入一条小字状态，带时间戳
    QString timestamp = QDateTime::currentDateTime().toString("hh:mm:ss");
    QTextBrowser *browser = ui->textJiaguwen;
    QTextCursor cursor = browser->textCursor();
    cursor.movePosition(QTextCursor::End);
    cursor.insertHtml(QString(
        "<div style='margin:2px 0;'>"
        "<span style='color:#bbb; font-size:8pt;'>[%1]</span> "
        "<span style='color:#aaa; font-size:8pt;'>%2</span>"
        "</div>"
    ).arg(timestamp, msg));
    browser->moveCursor(QTextCursor::End);
}

void Widget::setServerRunning(bool running)
{
    ui->btnStartStop->setText(running ? "停止服务" : "启动服务");
    ui->spinPort->setEnabled(!running);
    ui->btnSend->setEnabled(running);
    ui->editMessage->setEnabled(running);

    if (running) {
        ui->labelStatus->setText("● 运行中");
        ui->labelStatus->setStyleSheet("color: #4CAF50; font-weight: bold; font-size: 10pt;");
    } else {
        ui->labelStatus->setText("● 未启动");
        ui->labelStatus->setStyleSheet("color: #999; font-weight: bold; font-size: 10pt;");
    }
}

// ==================== HTTP 静态文件服务器 ====================

void Widget::startHttpServer()
{
    if (m_httpServer) return;

    m_httpServer = new QTcpServer(this);
    connect(m_httpServer, &QTcpServer::newConnection, this, [this]() {
        while (m_httpServer->hasPendingConnections()) {
            QTcpSocket *sock = m_httpServer->nextPendingConnection();
            connect(sock, &QTcpSocket::readyRead, this, [this, sock]() {
                handleHttpRequest(sock);
            });
            connect(sock, &QTcpSocket::disconnected, sock, &QTcpSocket::deleteLater);
        }
    });

    if (m_httpServer->listen(QHostAddress::LocalHost, HTTP_PORT)) {
        status(QString("HTTP 服务已启动 → http://localhost:%1").arg(HTTP_PORT));
    } else {
        status(QString("HTTP 启动失败: %1").arg(m_httpServer->errorString()));
        delete m_httpServer;
        m_httpServer = nullptr;
    }
}

void Widget::stopHttpServer()
{
    if (m_httpServer) {
        m_httpServer->close();
        delete m_httpServer;
        m_httpServer = nullptr;
    }
}

void Widget::handleHttpRequest(QTcpSocket *sock)
{
    QByteArray data = sock->readAll();
    QString request = QString::fromUtf8(data);
    QStringList lines = request.split("\r\n", Qt::SkipEmptyParts);
    if (lines.isEmpty()) { sock->deleteLater(); return; }

    QStringList reqParts = lines[0].split(' ');
    if (reqParts.size() < 2) { sock->deleteLater(); return; }

    QString method = reqParts[0];
    QString rawPath = reqParts[1];

    if (method != "GET") {
        QByteArray rsp = "HTTP/1.1 405 Method Not Allowed\r\n"
                         "Content-Type: text/plain\r\n"
                         "Connection: close\r\n\r\n"
                         "405 Only GET supported";
        sock->write(rsp);
        sock->disconnectFromHost();
        return;
    }

    QString path = rawPath;
    int queryIdx = path.indexOf('?');
    if (queryIdx >= 0) path = path.left(queryIdx);
    int hashIdx = path.indexOf('#');
    if (hashIdx >= 0) path = path.left(hashIdx);

    if (path == "/") path = "/index.html";
    path = QUrl::fromPercentEncoding(path.toUtf8());

    if (path.contains("..")) {
        QByteArray rsp = "HTTP/1.1 403 Forbidden\r\n"
                         "Content-Type: text/plain\r\n"
                         "Connection: close\r\n\r\n"
                         "403 Forbidden";
        sock->write(rsp);
        sock->disconnectFromHost();
        return;
    }

    QString filePath = m_wwwPath + path;
    QFileInfo fileInfo(filePath);

    if (!fileInfo.exists() || !fileInfo.isFile()) {
        QByteArray body = QString(
            "<!DOCTYPE html><html><head><meta charset='utf-8'><title>404</title></head>"
            "<body style='font-family:sans-serif;text-align:center;padding:3rem;'>"
            "<h1 style='color:#8B4513;'>404 — 文件未找到</h1>"
            "<p>%1</p><p><a href='/'>返回首页</a></p>"
            "</body></html>"
        ).arg(path).toUtf8();

        QByteArray rsp = "HTTP/1.1 404 Not Found\r\n"
                         "Content-Type: text/html; charset=utf-8\r\n"
                         "Content-Length: " + QByteArray::number(body.size()) + "\r\n"
                         "Connection: close\r\n\r\n";
        rsp += body;
        sock->write(rsp);
        sock->disconnectFromHost();
        return;
    }

    QFile file(filePath);
    if (!file.open(QIODevice::ReadOnly)) {
        QByteArray rsp = "HTTP/1.1 500 Internal Server Error\r\n"
                         "Connection: close\r\n\r\n"
                         "500 Cannot read file";
        sock->write(rsp);
        sock->disconnectFromHost();
        return;
    }

    QByteArray content = file.readAll();
    file.close();

    QMimeDatabase mimeDb;
    QString mimeType = mimeDb.mimeTypeForFile(filePath).name();
    if (filePath.endsWith(".js"))
        mimeType = "application/javascript; charset=utf-8";
    else if (filePath.endsWith(".css"))
        mimeType = "text/css; charset=utf-8";
    else if (filePath.endsWith(".html") || filePath.endsWith(".htm"))
        mimeType = "text/html; charset=utf-8";
    else if (filePath.endsWith(".svg"))
        mimeType = "image/svg+xml";
    else if (filePath.endsWith(".json"))
        mimeType = "application/json; charset=utf-8";

    QByteArray rsp;
    rsp += "HTTP/1.1 200 OK\r\n";
    rsp += "Content-Type: " + mimeType.toUtf8() + "\r\n";
    rsp += "Content-Length: " + QByteArray::number(content.size()) + "\r\n";
    rsp += "Access-Control-Allow-Origin: *\r\n";
    rsp += "Cache-Control: no-cache\r\n";
    rsp += "Connection: close\r\n";
    rsp += "\r\n";
    rsp += content;

    sock->write(rsp);
    sock->disconnectFromHost();
}
