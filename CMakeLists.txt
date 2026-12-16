cmake_minimum_required(VERSION 3.22)

project(products LANGUAGES CXX)

find_package(Qt6 6.12 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.12)

qt_add_executable(products main.cpp product.h)

qt_add_qml_module(products
    URI Products
    QML_FILES Main.qml
)

target_link_libraries(products PRIVATE Qt6::Quick Qt6::QuickControls2)
