// DeviceInfo.h: 定义设备数据结构
#ifndef DEVICEINFO_H
#define DEVICEINFO_H

#include <QString>

struct DeviceInfo {
    QString code;
    QString name;

    double temperature = 0.0;
    double current = 0.0;

    QString status;
};

#endif // DEVICEINFO_H
