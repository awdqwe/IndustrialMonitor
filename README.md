# IndustrialMonitor · 工业设备远程监控上位机

基于 **Qt 6 (QML + C++)** 的工业设备远程监控上位机程序，作为毕业设计的一部分。当前阶段通过本地模拟数据完成界面与数据模型验证，后续将与树莓派端设备采集程序（尚未开发）通过通信对接，替换模拟数据为真实遥测数据。

## 功能特性

- **实时监测**：设备运行状态、温度、电流等遥测数据的列表展示与告警着色
- **数据概览**：设备总数 / 运行中 / 警告 / 离线 统计卡片
- **模块化架构**：C++ 侧 `QAbstractListModel` 数据模型 + QML 侧 `ListView` 视图分离
- 预留扩展入口：历史数据、报警管理、设备管理、系统设置（侧边栏占位）

## 技术栈

| 项 | 说明 |
| --- | --- |
| 语言 | C++17 |
| UI 框架 | Qt 6 Quick (QML) · Qt Quick Controls / Layouts |
| 构建系统 | CMake ≥ 3.16 |
| 架构模式 | Model/View（`QAbstractListModel` + QML `ListView`） |

## 工程结构

```
IndustrialMonitor/
├── CMakeLists.txt              # 构建配置
├── qml/
│   └── Main.qml                # 主界面（标题栏、侧边栏、概览卡片、设备列表）
└── src/
    ├── main.cpp                # 程序入口，注册 C++ 模型到 QML，模拟数据定时刷新
    └── model/
        ├── DeviceInfo.h        # 设备数据结构体（编号/名称/温度/电流/状态）
        ├── DeviceModel.h       # QAbstractListModel 声明（角色定义）
        └── DeviceModel.cpp     # 模型实现（初始数据、数据读取、数据更新）
```

## 核心设计

### C++ 数据模型 ↔ QML 视图

`DeviceModel` 继承 `QAbstractListModel`，通过 `roleNames()` 将 C++ 角色映射为 QML 可直接访问的字段：

| 角色 | QML 字段 | 含义 |
| --- | --- | --- |
| `CodeRole` | `code` | 设备编号 |
| `NameRole` | `name` | 设备名称 |
| `TemperatureRole` | `temperature` | 温度 (°C) |
| `CurrentRole` | `current` | 电流 (A) |
| `StatusRole` | `status` | 状态（运行 / 警告 / 离线） |

`main.cpp` 中通过 `engine.rootContext()->setContextProperty("deviceModel", &deviceModel)` 将模型注册为 QML 上下文属性，`ListView` 以 `model: deviceModel` 直接绑定，字段自动填充到 delegate。

### 数据更新机制

`updateDevice()` 为 `Q_INVOKABLE` 方法，可被 QML 调用；内部通过 `emit dataChanged(...)` 通知视图局部刷新，避免整表重建：

```cpp
emit dataChanged(modelIndex, modelIndex, {TemperatureRole, CurrentRole, StatusRole});
```

### 状态着色

QML delegate 依据 `status` 字段实时着色：

| 状态 | 颜色 |
| --- | --- |
| 运行 | 绿 `#16A34A` |
| 警告 | 橙 `#D97706` |
| 离线 | 红 `#DC2626` |

## 当前数据来源（模拟）

`main.cpp` 中使用 `QTimer` 每秒触发一次，对前 3 台设备用 `QRandomGenerator` 生成随机温度（30–45 °C）与电流（1–5 A），温度 > 40 °C 时置为“警告”。初始设备清单由 `DeviceModel` 构造函数写死，含 1 台离线设备（DEV004）。

## 后续规划（对接树莓派）

> 树莓派端采集程序尚未开发，以下为上位机侧预留的接入方向。

1. **通信选型**：建议 TCP Socket（`QTcpSocket`）或 MQTT（`QMqttClient`）对接树莓派采集端
2. **数据替换**：以真实遥测数据替代 `QTimer` 随机模拟值，扩展 `DeviceInfo` 字段承载传感器原始数据
3. **协议设计**：定义设备上报帧格式（如 JSON / 自定义二进制）及心跳、断线重连机制
4. **功能补全**：实现“历史数据 / 报警管理 / 设备管理 / 系统设置”侧边栏及对应页面

## 构建与运行

### 环境要求

- Qt 6.10+（含 `qtdeclarative`、`qtquickcontrols2`）
- CMake ≥ 3.16
- 支持 C++17 的编译器（MSVC / GCC / MinGW）

### 构建步骤

```bash
cmake -B build -S .
cmake --build build
```

### 运行

```bash
./build/appIndustrialMonitor          # Linux / macOS
./build/appIndustrialMonitor.exe      # Windows
```

## License

见 [LICENSE](LICENSE)。
