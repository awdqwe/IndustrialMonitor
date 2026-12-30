#ifndef TCPCLIENT_H
#define TCPCLIENT_H

#include <QObject>
#include <QTcpSocket>
#include <QString>

class TcpClient : public QObject {
    Q_OBJECT
public:
    explicit TcpClient(QObject *parent = nullptr);
    // 连接服务器
    void connectToServer(const QString &host, quint16 port);
    // 断开
    void disconnectFronServer();
    // 获取状态
    bool isconnected() const;
signals:
    // 连接成功
    void tcpconnected();
    // 连接断开
    void tcpdisconnected();
    // 网络错误
    void errorOccurred(const QString &msg);

private:
    // Qt 提供的 TCP 客户端套接字 负责建立连接、发送数据和接收数据
    QTcpSocket m_socket;
};

#endif // TCPCLIENT_H
