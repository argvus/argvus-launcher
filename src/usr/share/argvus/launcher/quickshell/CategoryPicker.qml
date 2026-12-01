pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ComboBox {
    id: categories
    required property var launcher
    font.family: categories.launcher.textFont
    font.pixelSize: 14
    visible: !categories.launcher.submenu
    model: [""].concat(categories.launcher.preferences.sources)
    currentIndex: Math.max(0, model.indexOf(categories.launcher.category))
    textRole: ""
    implicitHeight: categories.launcher.controlHeight
    Layout.minimumHeight: implicitHeight
    leftPadding: 12
    rightPadding: 24
    topPadding: 4
    bottomPadding: 4
    background: Rectangle {
        color: categories.launcher.selected
        radius: categories.launcher.windowRadius > 0 ? Math.min(4, categories.launcher.windowRadius) : 0
        border.width: categories.launcher.borderWidth
        border.color: categories.activeFocus ? categories.launcher.accent : categories.launcher.muted
    }
    contentItem: Text {
        font.family: categories.launcher.textFont
        font.pixelSize: 14
        text: categories.displayText
        color: categories.launcher.foreground
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    indicator: Text {
        text: "▾"
        color: categories.launcher.foreground
        x: categories.width - width - 8
        y: (categories.height - height) / 2
    }
    popup: Popup {
        y: categories.height + 4
        width: categories.width
        padding: 4
        background: Rectangle {
            color: categories.launcher.background
            radius: categories.launcher.windowRadius > 0 ? Math.min(4, categories.launcher.windowRadius) : 0
            border.width: categories.launcher.borderWidth
            border.color: categories.launcher.accent
        }
        contentItem: ListView {
            implicitHeight: Math.min(contentHeight, 320)
            clip: true
            model: categories.popup.visible ? categories.delegateModel : null
            currentIndex: categories.highlightedIndex
            ScrollBar.vertical: ScrollBar {}
        }
    }
    palette.window: categories.launcher.background
    palette.base: categories.launcher.background
    palette.button: categories.launcher.selected
    palette.buttonText: categories.launcher.foreground
    palette.text: categories.launcher.foreground
    palette.highlight: categories.launcher.accent
    palette.highlightedText: categories.launcher.foreground
    palette.mid: categories.launcher.accent
    palette.dark: categories.launcher.background
    palette.light: categories.launcher.selected
    displayText: categories.launcher.category === "" ? categories.launcher.tr("all") : categories.launcher.tr("source_" + categories.launcher.category)
    delegate: ItemDelegate {
        id: categoryDelegate
        required property var modelData
        background: Rectangle {
            color: categoryDelegate.hovered || categoryDelegate.highlighted ? categories.launcher.selected : categories.launcher.background
            radius: categories.launcher.windowRadius > 0 ? Math.min(4, categories.launcher.windowRadius) : 0
        }
        palette.text: categories.launcher.foreground
        palette.highlightedText: categories.launcher.foreground
        width: categories.popup.availableWidth
        implicitHeight: Math.max(28, implicitContentHeight + topPadding + bottomPadding)
        leftPadding: 12
        rightPadding: 8
        topPadding: 4
        bottomPadding: 4
        text: modelData === "" ? categories.launcher.tr("all") : categories.launcher.tr("source_" + modelData)
    }
    onActivated: index => categories.launcher.selectCategory(categories.model[index])
}
