#include "DeviceModel.h"
#include "DeviceInfo.h"

DeviceModel::DeviceModel(QObject *parent) : QAbstractListModel(parent) {
    m_devices.append({"DEV001", "生产设备 A", 36.8, 2.8, "运行"});
    m_devices.append({"DEV002", "生产设备 B", 42.1, 3.2, "警告"});
    m_devices.append({"DEV003", "生产设备 C", 40.1, 1.2, "运行"});
    m_devices.append({"DEV004", "生产设备 D",  0.0, 0.0, "离线"});
}

int DeviceModel::rowCount(const QModelIndex &parent) const {
    if (parent.isValid())
        return 0;
    return m_devices.count();
}

QVariant DeviceModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() < 0 || index.row() >= m_devices.count())
        return QVariant();
    const DeviceInfo &device =m_devices.at(index.row());
    switch (role) {
    case CodeRole:
        return device.code;
    case NameRole:
        return device.name;
    case TemperatureRole:
        return device.temperature;
    case CurrentRole:
        return device.current;
    case StatusRole:
        return device.status;
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> DeviceModel::roleNames() const {
    QHash<int, QByteArray> roles;

    roles[CodeRole] = "code";
    roles[NameRole] = "name";
    roles[TemperatureRole] = "temperature";
    roles[CurrentRole] = "current";
    roles[StatusRole] = "status";

    return roles;
}

void DeviceModel::updateDevice(int row, double temperature, double current, const QString &status) {
    if(row < 0 || row >= m_devices.count())
        return;
    DeviceInfo &device = m_devices[row];
    device.temperature = temperature;
    device.current = current;
    device.status = status;

    QModelIndex modelIndex = index(row, 0);

    // Role 列表 告诉 Qt 哪些字段发生变化
    emit dataChanged(modelIndex, modelIndex, {TemperatureRole, CurrentRole, StatusRole});
}
