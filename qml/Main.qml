import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window

    width: 1100
    height: 720
    minimumWidth: 900
    minimumHeight: 600
    visible: true
    title: "XX工业设备远程监控"
    color: "#f5f5f5"

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // 顶部标题栏
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            color: "#172B4D"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 24
                anchors.rightMargin: 24

                Label {
                    text: "工业设备远程监测系统"
                    color: "white"
                    font.pixelSize: 21
                    font.bold: true
                }

                Item { Layout.fillWidth: true }

                Label {
                    text: "系统在线"
                    color: "#4ADE80"
                    font.pixelSize: 14
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            // 左侧导航栏
            Rectangle {
                Layout.preferredWidth: 190
                Layout.fillHeight: true
                color: "#FFFFFF"

                ColumnLayout {
                    anchors.fill: parent
                    anchors.topMargin: 24
                    spacing: 8

                    Repeater {
                        model: ["实时监测", "历史数据", "报警管理", "设备管理", "系统设置"]

                        delegate: Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 48
                            Layout.leftMargin: 12
                            Layout.rightMargin: 12
                            radius: 6
                            color: index === 0 ? "#E8F0FE" : "transparent"

                            Label {
                                anchors.left: parent.left
                                anchors.leftMargin: 18
                                anchors.verticalCenter: parent.verticalCenter
                                text: modelData
                                color: index === 0 ? "#2563EB" : "#475569"
                                font.pixelSize: 15
                                font.bold: index === 0
                            }
                        }
                    }

                    Item { Layout.fillHeight: true }
                }
            }

            // 右侧内容区
            ScrollView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true

                // 使用 Item 作为 ScrollView 的 contentItem，并确保宽度
                Item {
                    width: parent.width
                    height: contentLayout.implicitHeight

                    ColumnLayout {
                        id: contentLayout
                        width: parent.width
                        spacing: 20

                        Label {
                            Layout.leftMargin: 24
                            Layout.topMargin: 24
                            text: "实时监测"
                            font.pixelSize: 23
                            font.bold: true
                            color: "#172B4D"
                        }

                        // 数据概览
                        GridLayout {
                            Layout.fillWidth: true
                            Layout.leftMargin: 24
                            Layout.rightMargin: 24
                            columns: 4
                            columnSpacing: 16
                            rowSpacing: 16

                            Repeater {
                                // 修复：使用正确的属性名
                                model: [
                                    { title: "设备总数", value: "4", color: "#2563EB" },
                                    { title: "运行中", value: "2", color: "#16A34A" },
                                    { title: "警告", value: "1", color: "#D97706" },
                                    { title: "离线", value: "1", color: "#DC2626" }
                                ]

                                delegate: Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 115
                                    radius: 8
                                    color: "white"
                                    border.color: "#E2E8F0"
                                    border.width: 1

                                    Column {
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 18
                                        spacing: 12

                                        Label {
                                            text: modelData.title
                                            color: "#64748B"
                                            font.pixelSize: 14
                                        }

                                        Label {
                                            text: modelData.value
                                            color: modelData.color
                                            font.pixelSize: 25
                                            font.bold: true
                                        }
                                    }
                                }
                            }
                        }

                        // 设备列表标题
                        Label {
                            Layout.leftMargin: 24
                            text: "设备实时状态"
                            font.pixelSize: 18
                            font.bold: true
                            color: "#172B4D"
                        }

                        // 设备列表
                        ListView {
                            Layout.fillWidth: true
                            Layout.leftMargin: 24
                            Layout.rightMargin: 24
                            Layout.preferredHeight: contentHeight // 根据内容自动撑开高度，避免硬编码 220

                            model: deviceModel
                            interactive: false
                            clip: true

                            delegate: Rectangle {
                                width: ListView.view.width
                                height: 55
                                color: index % 2 === 0 ? "#F8FAFC" : "white"

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 16
                                    anchors.rightMargin: 16
                                    spacing: 12

                                    Label {
                                        Layout.fillWidth: true
                                        Layout.preferredWidth: 0 // 关键：忽略文本本身宽度，强制等分（也可按比例设数值如 1、2 等）
                                        elide: Text.ElideRight
                                        text: code
                                    }

                                    Label {
                                        Layout.fillWidth: true
                                        Layout.preferredWidth: 0
                                        elide: Text.ElideRight
                                        text: name
                                    }

                                    Label {
                                        Layout.fillWidth: true
                                        Layout.preferredWidth: 0
                                        elide: Text.ElideRight
                                        text: temperature.toFixed(1)
                                    }

                                    Label {
                                        Layout.fillWidth: true
                                        Layout.preferredWidth: 0
                                        elide: Text.ElideRight
                                        text: current.toFixed(1)
                                    }

                                    Label {
                                        Layout.fillWidth: true
                                        Layout.preferredWidth: 0
                                        elide: Text.ElideRight
                                        text: status
                                        color: status === "运行"
                                               ? "#16A34A"
                                               : status === "警告"
                                                 ? "#D97706"
                                                 : "#DC2626"
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}