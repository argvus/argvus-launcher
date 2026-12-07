pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Effects
import Quickshell.Io
import QtQuick.Controls
import QtQuick.Layouts

// Windowed and fullscreen grid presentation. Both variants share the same
// search field, engine results and keyboard handling; `fullscreen` only changes
// the surface the content is drawn on. Results come from every Search source
// enabled in Control Center, in the engine's ranking order.
Item {
    id: mode
    required property var launcher
    property bool fullscreen: false

    function forceFocus() {
        search.forceActiveFocus();
    }

    onFullscreenChanged: if (visible)
        mode.forceFocus()

    Connections {
        target: mode.launcher
        function onSelectionEpochChanged() {
            grid.setIndex(mode.launcher.selectedIndex);
        }
    }

    Rectangle {
        id: surface
        anchors.fill: parent
        visible: mode.fullscreen
        color: mode.launcher.background
        Loader {
            anchors.fill: parent
            // The decoded wallpaper stays loaded between openings, so it is on
            // screen with the first frame instead of after an asynchronous load.
            active: mode.fullscreen && mode.launcher.prepared && !mode.launcher.highContrast
                    && mode.launcher.desktopEffects.transparency_launchers_enabled !== false
            sourceComponent: Image {
                FileView {
                    id: appearance
                    path: mode.launcher.configHome + "/argvus/config/appearance.json"
                    watchChanges: true
                    printErrors: false
                    onFileChanged: reload()
                }
                source: {
                    // Wait for the surface size, so the first decode already
                    // uses the final source size.
                    if (width <= 0 || height <= 0)
                        return "";
                    try {
                        const path = JSON.parse(appearance.text()).wallpaper;
                        return path.startsWith("/") ? "file://" + path.split("/").map(encodeURIComponent).join("/") : "";
                    } catch (error) {
                        return "";
                    }
                }
                asynchronous: true
                fillMode: Image.PreserveAspectCrop
                // Decode at the surface size: the wallpaper is only shown
                // scaled to cover it, so full resolution is wasted work.
                sourceSize: Qt.size(Math.max(1, width), Math.max(1, height))
                clip: true
                opacity: Math.min(1, Math.max(0, (mode.launcher.desktopEffects.transparency_launchers_value ?? 15) / 100))
                layer.enabled: status === Image.Ready && mode.launcher.desktopEffects.blur_global_enabled !== false
                layer.effect: MultiEffect {
                    blurEnabled: true
                    blur: 0.65
                    autoPaddingEnabled: false
                }
            }
        }
        Keys.onEscapePressed: mode.launcher.back()
        MouseArea {
            anchors.fill: parent
        }
    }

    // Floating surface for the windowed grid.
    Rectangle {
        id: panel
        visible: !mode.fullscreen
        anchors.horizontalCenter: parent.horizontalCenter
        y: Math.max(24, (parent.height - height) * 0.22)
        width: Math.min(980, parent.width - 32)
        height: Math.min(640, parent.height - 48)
        radius: mode.launcher.windowRadius
        color: mode.launcher.background
        border.color: mode.launcher.borderWidth > 0 ? mode.launcher.accent : "transparent"
        border.width: mode.launcher.borderWidth
        Keys.onEscapePressed: mode.launcher.back()
        MouseArea {
            anchors.fill: parent
        }
    }

    ColumnLayout {
        anchors.fill: mode.fullscreen ? surface : panel
        anchors.margins: mode.fullscreen ? Math.max(24, Math.min(80, parent.width * 0.08)) : 18
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            spacing: 14
            Label {
                text: "ARGVUS"
                color: 0.299 * mode.launcher.accent.r + 0.587 * mode.launcher.accent.g + 0.114 * mode.launcher.accent.b >= 128 / 255 ? "black" : "white"
                font.family: "monospace"
                font.bold: true
                font.pixelSize: 21
                leftPadding: 10
                rightPadding: 10
                topPadding: 2
                bottomPadding: 2
                background: Rectangle {
                    color: mode.launcher.accent
                }
            }
            Label {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: mode.launcher.tr("grid_title")
                color: mode.launcher.foreground
                font.family: "monospace"
                font.bold: true
                font.pixelSize: 24
                elide: Text.ElideRight
            }
            Button {
                id: configureButton
                text: "󰒓"
                Layout.preferredWidth: 28
                Layout.preferredHeight: 28
                palette.buttonText: mode.launcher.foreground
                background: Rectangle {
                    color: configureButton.hovered ? mode.launcher.selected : "transparent"
                    radius: mode.launcher.windowRadius
                    border.color: configureButton.activeFocus ? mode.launcher.accent : "transparent"
                }
                font.family: "Symbols Nerd Font Mono"
                font.pixelSize: 18
                Accessible.name: mode.launcher.tr("configure")
                ToolTip.visible: hovered
                ToolTip.text: mode.launcher.tr("configure")
                onClicked: mode.launcher.send({
                    op: "configure"
                })
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.maximumWidth: mode.fullscreen ? 840 : -1
            Layout.alignment: Qt.AlignHCenter
            TextField {
                id: search
                Layout.fillWidth: true
                font.family: mode.launcher.textFont
                font.pixelSize: 15
                Layout.preferredHeight: mode.launcher.controlHeight
                leftPadding: 14
                rightPadding: 14
                color: mode.launcher.foreground
                placeholderTextColor: mode.launcher.muted
                selectionColor: mode.launcher.highContrast ? mode.launcher.accent : palette.highlight
                selectedTextColor: mode.launcher.highContrast ? mode.launcher.background : palette.highlightedText
                placeholderText: mode.launcher.tr(mode.launcher.submenu ? "choose_device" : "placeholder")
                background: Rectangle {
                    color: mode.launcher.selected
                    radius: mode.launcher.windowRadius > 0 ? Math.min(6, mode.launcher.windowRadius) : 0
                    border.width: mode.launcher.borderWidth
                    border.color: mode.launcher.accent
                }
                text: mode.launcher.queryText
                onTextEdited: mode.launcher.setQueryText(text)
                Keys.onPressed: event => {
                    const key = event.key;
                    if (key === Qt.Key_Up) {
                        mode.launcher.navigateGrid(grid.columns, 0, -1);
                        event.accepted = true;
                    } else if (key === Qt.Key_Down) {
                        mode.launcher.navigateGrid(grid.columns, 0, 1);
                        event.accepted = true;
                    } else if (key === Qt.Key_Left) {
                        mode.launcher.navigateGrid(grid.columns, -1, 0);
                        event.accepted = true;
                    } else if (key === Qt.Key_Right) {
                        mode.launcher.navigateGrid(grid.columns, 1, 0);
                        event.accepted = true;
                    } else if (key === Qt.Key_Return || key === Qt.Key_Enter) {
                        mode.launcher.choose(mode.launcher.selectedIndex);
                        event.accepted = true;
                    } else if (key === Qt.Key_Escape) {
                        mode.launcher.back();
                        event.accepted = true;
                    } else if (key === Qt.Key_F && (event.modifiers & Qt.ControlModifier)) {
                        if (mode.launcher.results[mode.launcher.selectedIndex])
                            mode.launcher.send({
                                op: "favorite",
                                id: mode.launcher.results[mode.launcher.selectedIndex].id
                            });
                        event.accepted = true;
                    }
                }
            }
            CategoryPicker {
                launcher: mode.launcher
                Layout.preferredWidth: Math.min(184, mode.width * 0.3)
                visible: !mode.launcher.submenu
            }
        }

        AppGrid {
            id: grid
            Layout.fillWidth: true
            Layout.fillHeight: true
            launcher: mode.launcher
            entries: mode.launcher.results
            onActivated: index => mode.launcher.choose(index)
        }

        Label {
            Layout.fillWidth: true
            visible: mode.launcher.status !== ""
            text: mode.launcher.status
            color: mode.launcher.foreground
            wrapMode: Text.Wrap
            font.family: mode.launcher.textFont
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 1
            color: mode.launcher.muted
            opacity: 0.35
        }

        Label {
            Layout.fillWidth: true
            wrapMode: Text.Wrap
            font.family: mode.launcher.textFont
            text: mode.launcher.tr("grid_hints")
            color: mode.launcher.muted
            font.pixelSize: 12
        }
    }
}
