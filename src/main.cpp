#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext> // QQmlContext将C++对象暴露给QML(注册为QML上下文属性),QML ListView读取模型数据并生成设备列表
#include <QTimer>
#include <QRandomGenerator>

#include "model/DeviceModel.h"

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    DeviceModel deviceModel;
    engine.rootContext()->setContextProperty("deviceModel", &deviceModel);

    QTimer timer;
    QObject::connect(&timer, &QTimer::timeout, [&deviceModel]() {
        for (int i = 0; i<3; i++) {
            double temperature = 30.0 + QRandomGenerator::global()->generateDouble() * 15.0;
            double current = 1.0 + QRandomGenerator::global()->generateDouble() * 4.0;
            QString status = temperature > 40.0 ? "警告" : "运行";

            deviceModel.updateDevice(i, temperature, current, status);
        }
    });
    timer.start(1000);

    // 加载QML
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("IndustrialMonitor", "Main");

    return QGuiApplication::exec();
}
