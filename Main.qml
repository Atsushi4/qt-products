import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQml.Models

ApplicationWindow {
    id: window

    required property AbstractItemModel products

    width: 480
    height: 640
    visible: true
    title: "Qt なプロダクト"

    SortFilterProxyModel {
        id: shownProducts

        model: window.products

        filters: [
            RegExpFilter {
                roleName: "name"
                regExp: new RegExp(searchField.text.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"), "i")
            },
            ValueFilter {
                roleName: "category"
                value: categoryBox.currentText
                enabled: categoryBox.currentIndex > 0
            },
            ValueFilter {
                roleName: "installed"
                value: true
                enabled: installedOnly.checked
            }
        ]

        sorters: [
            StringSorter {
                roleName: "qtVersion"
                numericMode: true
                sortOrder: Qt.DescendingOrder
                enabled: sortBox.currentIndex === 1
            },
            StringSorter {
                roleName: "name"
                caseSensitivity: Qt.CaseInsensitive
            }
        ]
    }

    header: ToolBar {
        GridLayout {
            anchors.fill: parent
            columns: 2

            TextField {
                id: searchField
                Layout.fillWidth: true
                placeholderText: "名前で検索"
            }
            ComboBox {
                id: sortBox
                model: ["名前順", "Qt の新しい順"]
            }
            ComboBox {
                id: categoryBox
                Layout.fillWidth: true
                model: ["すべての分野", "毎日使う", "配信・動画", "ゲーム", "仕事", "開発", "3D"]
            }
            CheckBox {
                id: installedOnly
                text: "入れているものだけ"
            }
        }
    }

    ListView {
        id: list

        anchors.fill: parent
        clip: true
        model: shownProducts

        delegate: ItemDelegate {
            id: row

            required property var model
            required property string name
            required property string category
            required property string qtVersion
            required property bool installed

            width: ListView.view.width

            contentItem: RowLayout {
                CheckBox {
                    checked: row.installed
                    onToggled: row.model.installed = checked
                }
                Label {
                    text: row.name
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                }
                Label {
                    text: row.category
                    opacity: 0.6
                }
                Label {
                    text: "Qt " + row.qtVersion
                    Layout.preferredWidth: 70
                }
            }
        }
    }

    footer: Label {
        padding: 8
        text: list.count + " 件"
    }
}
