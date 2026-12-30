cmake_minimum_required(VERSION 3.16)

project(IndustrialMonitor VERSION 0.1 LANGUAGES CXX) # project() 定义项目

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(Qt6 REQUIRED COMPONENTS Quick) # find_package() 查找 Qt 库

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appIndustrialMonitor # qt_add_executable() 创建C++的程序
    src/main.cpp
    src/model/DeviceInfo.h
    src/model/DeviceModel.h
    src/model/DeviceModel.cpp
    src/network/TcpClient.h
    src/network/TcpClient.cpp
)
qt_add_qml_module(appIndustrialMonitor # qt_add_qml_module() 将QML文件加入QML模块
    URI IndustrialMonitor
    QML_FILES
        qml/Main.qml
        SOURCES src/network/tcpclient.h src/network/tcpclient.cpp
)
add_custom_target(project_docs SOURCES
    README.md
    LICENSE
    log.txt
)
# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appIndustrialMonitor PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appIndustrialMonitor
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appIndustrialMonitor # target_link_libraries() 链接库
    PRIVATE Qt6::Quick
)

install(TARGETS appIndustrialMonitor
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
