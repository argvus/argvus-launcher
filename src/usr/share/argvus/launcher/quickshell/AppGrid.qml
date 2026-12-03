pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// Shared result grid used by the windowed and fullscreen grid modes. Entries
// may come from any enabled Search source, not just applications. The launcher
// root owns the search state; this component only presents the current results
// and reports the cell the user activates.
Item {
    id: grid
    property var launcher
    property var entries: []
    property alias currentIndex: view.currentIndex
    property int columns: Math.max(1, Math.floor(view.width / view.cellWidth))

    signal activated(int index)
    signal focused(int index)

    function setIndex(index) {
        const bounded = Math.max(0, Math.min(grid.entries.length - 1, index));
        if (bounded !== view.currentIndex) {
            view.currentIndex = bounded;
        }
        view.positionViewAtIndex(bounded, GridView.Contain);
    }

    GridView {
        id: view
        anchors.fill: parent
        clip: true
        model: grid.entries
        reuseItems: true
        cellWidth: 168
        cellHeight: 148
        currentIndex: 0
        boundsBehavior: Flickable.StopAtBounds
        keyNavigationWraps: false
        focus: false
        ScrollBar.vertical: ScrollBar {}
        onCurrentIndexChanged: {
            if (currentIndex >= 0) {
                positionViewAtIndex(currentIndex, GridView.Contain);
                grid.launcher.selectedIndex = currentIndex;
            }
        }
        delegate: Item {
            id: cell
            required property var modelData
            required property int index
            Accessible.role: Accessible.ListItem
            Accessible.name: cell.modelData.title
            Accessible.description: cell.modelData.description || ""
            Accessible.selected: view.currentIndex === cell.index
            Accessible.onPressAction: grid.activated(cell.index)
            width: view.cellWidth
            height: view.cellHeight
            Rectangle {
                anchors.fill: parent
                anchors.margins: 6
                radius: Math.min(8, Math.max(0, grid.launcher.windowRadius))
                color: view.currentIndex === cell.index ? grid.launcher.selected : "transparent"
                border.width: view.currentIndex === cell.index ? 1 : 0
                border.color: grid.launcher.accent
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 6
                    Item {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 56
                        Image {
                            id: cellIcon
                            anchors.centerIn: parent
                            source: grid.launcher.preferences.show_icons === false ? "" : grid.launcher.iconSource(cell.modelData.icon)
                            asynchronous: true
                            sourceSize.width: 48
                            sourceSize.height: 48
                            visible: grid.launcher.preferences.show_icons !== false && source.toString() !== "" && status !== Image.Error
                        }
                        Label {
                            anchors.centerIn: parent
                            visible: !cellIcon.visible
                            text: grid.launcher.glyph(cell.modelData.category)
                            font.family: "Symbols Nerd Font Mono"
                            font.pixelSize: 40
                            color: grid.launcher.accent
                        }
                    }
                    Label {
                        Layout.fillWidth: true
                        text: cell.modelData.title
                        color: grid.launcher.foreground
                        font.family: grid.launcher.textFont
                        font.pixelSize: 13
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        maximumLineCount: 2
                        elide: Text.ElideRight
                    }
                    Label {
                        Layout.fillWidth: true
                        text: cell.modelData.description || ""
                        visible: text !== ""
                        color: grid.launcher.muted
                        font.family: grid.launcher.textFont
                        font.pixelSize: 11
                        horizontalAlignment: Text.AlignHCenter
                        maximumLineCount: 1
                        elide: Text.ElideRight
                    }
                }
            }
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    view.currentIndex = cell.index;
                    grid.focused(cell.index);
                }
                onClicked: grid.activated(cell.index)
            }
        }
    }

    Label {
        anchors.centerIn: parent
        visible: grid.entries.length === 0
        text: grid.launcher.ready ? grid.launcher.tr("empty") : grid.launcher.tr("loading")
        color: grid.launcher.muted
        font.family: grid.launcher.textFont
    }
}
