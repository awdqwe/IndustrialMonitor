// DeviceMoudel.h: 声明设备模块类
#ifndef DEVICEMODEL_H
#define DEVICEMODEL_H

#include <QAbstractListModel>
#include <QList>

#include "DeviceInfo.h"

class DeviceModel : public QAbstractListModel { // DeviceModel是一个Qt列表模型,能够直接作为QML ListView的数据源
    Q_OBJECT
public:
    enum DeviceRoles { //定义设备角色数据供QML访问
        CodeRole = Qt::UserRole +1,
        NameRole,
        TemperatureRole,
        CurrentRole,
        StatusRole
    };

    explicit DeviceModel(QObject *parent = nullptr);

    // 返回设备数量
    int rowCount(const QModelIndex &parent = QModelIndex())const override;

    // 根据行号和角色获取数据
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole)const override;

    // 返回角色名称 转换Cpp Role为QML字段
    QHash<int, QByteArray> roleNames()const override;

    // 更新指定设备的数据(Q_INVOKABLE 允许 QML 调用这个 C++ 成员函数)
    Q_INVOKABLE void updateDevice(int row, double temperature, double current, const QString &status);

private:
    QList<DeviceInfo> m_devices;
};

#endif // DEVICEMODEL_H
