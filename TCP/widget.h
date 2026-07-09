#ifndef WIDGET_H
#define WIDGET_H

#include <QWidget>
#include <QTcpServer>
#include <QTcpSocket>
#include <QList>
#include <QTimer>
#include <QMap>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QMessageAuthenticationCode>

QT_BEGIN_NAMESPACE
namespace Ui {
class Widget;
}
QT_END_NAMESPACE

// 甲骨文字符信息: {汉字, detail.html的id}
struct JiaguwenInfo {
    QString character;   // 对应汉字，如 "日"
    QString detailId;    // detail.html# 的参数，如 "ri"
    QStringList ossImages; // OSS 上的甲骨文图片路径列表
};

// OSS 图片串行拷贝队列（定义在 widget.cpp）
struct OssCopyQueue;

class Widget : public QWidget
{
    Q_OBJECT

public:
    Widget(QWidget *parent = nullptr);
    ~Widget();

private slots:
    void on_btnStartStop_clicked();
    void on_btnSend_clicked();
    void on_btnClear_clicked();
    void on_editMessage_returnPressed();

    void onNewConnection();
    void onReadyRead();
    void onClientDisconnected();

    // ESP32 连接
    void onEspConnected();
    void onEspDisconnected();
    void onEspReadyRead();

private:
    void status(const QString &msg);
    void setServerRunning(bool running);
    void connectToEsp32();

    // 甲骨文相关
    void initJiaguwenMap();                              // 初始化拼音→甲骨文映射表
    void parseDetectionLine(const QString &line);         // 解析并显示一条检测结果
    QString makeDetailUrl(const QString &detailId) const; // 构造详情页超链接

    // 云平台上传 (阿里云 OSS)
    void uploadToOss(const QString &pinyin, const QString &character,
                     double confidence, double x, double y, double w, double h);
    void ossPutJson(const QString &objectName, const QByteArray &jsonBody, int retriesLeft);
    void ossCopyOneImage(QSharedPointer<struct OssCopyQueue> q, int retriesLeft);
    QString generateOssSignature(const QString &verb, const QString &contentType,
                                 const QString &date, const QString &resource,
                                 const QString &ossHeaders = QString()) const;

    // 云平台上传 (阿里云 API / Flask)
    void uploadToCloud(const QString &pinyin, const QString &character,
                       double confidence, double x, double y, double w, double h);

    // HTTP 静态文件服务器 (解决 file:// 协议 hash 丢失问题)
    void startHttpServer();
    void stopHttpServer();
    void handleHttpRequest(QTcpSocket *sock);

    Ui::Widget *ui;
    QTcpServer *m_server;
    QList<QTcpSocket *> m_clients;

    // ESP32 直连
    QTcpSocket *m_espSocket;
    QTimer     *m_espReconnectTimer;

    // HTTP 静态文件服务器
    QTcpServer *m_httpServer;

    // 云上传 — 阿里云 OSS (直传)
    bool    m_ossEnabled;
    bool    m_ossStopped;        // 停止服务后禁止新上传/重试
    QString m_ossEndpoint;      // e.g. oss-cn-hangzhou.aliyuncs.com
    QString m_ossBucket;        // bucket name
    QString m_ossAccessKeyId;
    QString m_ossAccessKeySecret;
    QList<QNetworkReply *> m_ossReplies;  // 在途请求，停止时统一取消

    // 云上传 — HTTP API (Flask 后端)
    QNetworkAccessManager *m_networkManager;
    QString m_cloudApiUrl;   // 阿里云 API 地址
    QString m_deviceId;      // 设备标识
    bool    m_uploadEnabled; // 是否启用云上传

    // 拼音 → 甲骨文信息 映射表 (key=无调号拼音, 如"ri")
    QMap<QString, JiaguwenInfo> m_jiaguwenMap;

    static constexpr quint16 HTTP_PORT = 9999;
    const QString m_wwwPath = QStringLiteral("C:/Users/yang/Desktop/1111/2222");
};

#endif // WIDGET_H
