#include "product.h"

#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include <vector>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    std::vector<Product> products = {
        { "Telegram Desktop", "毎日使う", "6.12.1" },
        { "LINE（PC 版）", "毎日使う", "6.6.3" },
        { "Google Earth Pro", "毎日使う", "5.5.1" },
        { "OBS Studio", "配信・動画", "6.11.1" },
        { "VLC media player", "配信・動画", "5.6.3" },
        { "Krita", "配信・動画", "6.11.3" },
        { "Audacity", "配信・動画", "6.10.1" },
        { "PCSX2", "ゲーム", "6.11.1" },
        { "TeamSpeak 3", "ゲーム", "5.15.2" },
        { "KeePassXC", "仕事", "6.11.2" },
        { "Flameshot", "仕事", "6.9.3" },
        { "Qt Creator", "開発", "6.12.1" },
        { "Wireshark", "開発", "6.12.1" },
        { "Oracle VirtualBox", "開発", "6.8.0" },
        { "FreeCAD", "3D", "6.11.3" },
        { "UltiMaker Cura", "3D", "6.10.0" },
    };

    // std::ref で渡すと、QML での変更が products に書き込まれる
    QRangeModel model(std::ref(products));

    QQmlApplicationEngine engine;
    engine.setInitialProperties({ { "products", QVariant::fromValue(&model) } });
    engine.loadFromModule("Products", "Main");
    if (engine.rootObjects().isEmpty())
        return 1;

    const int result = app.exec();

    for (const Product &product : products) {
        if (product.installed)
            qInfo().noquote() << "入れている:" << product.name;
    }
    return result;
}
