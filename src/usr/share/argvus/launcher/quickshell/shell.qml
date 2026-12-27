pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import org.argvus.i18n 1.0
import "grid.js" as GridNav

ShellRoot {
    id: root
    property bool opened: Quickshell.env("ARGVUS_LAUNCHER_START_HIDDEN") !== "1"
    property bool ready: false
    property bool submenu: false
    property bool resetSelection: true
    property int sequence: 0
    property int selectedIndex: 0
    property int selectionEpoch: 0
    property string queryText: ""
    property string category: ""
    property var results: []
    // The last home screen answer (empty query) for one category. The next
    // opening shows it at once, and the engine's fresh answer replaces it.
    property var homeResults: []
    property string homeCategory: ""
    // Set once the resident engine and the presentation were prepared after
    // the service started, so the first opening does not pay for them.
    property bool prepared: opened
    readonly property var desktopEffects: {
        const contents = effectsFile.text();
        try {
            return JSON.parse(contents) ?? {};
        } catch (error) {
            return {};
        }
    }
    readonly property bool highContrast: desktopEffects.high_contrast === true
    readonly property bool desktopAnimationsEnabled: desktopEffects.animations !== false
    readonly property bool reducedMotion: !desktopAnimationsEnabled || preferences.reduced_motion

    property var preferences: ({
            sources: [],
            favorites: [],
            reduced_motion: false
        })
    property var themeObject: null
    property var dockSnapshot: ({})
    readonly property bool lightIcons: iconMode.text().trim() === "light"
    property string status: ""
    property string locale: "en-US"
    property bool rightToLeft: false
    readonly property string catalogRoot: Quickshell.env("ARGVUS_I18N_DIR") || "/usr/share/argvus/i18n"
    readonly property string configHome: Quickshell.env("ARGVUS_CONFIG_HOME") || StandardPaths.writableLocation(StandardPaths.GenericConfigLocation)
    readonly property string dataHome: Quickshell.env("ARGVUS_DATA_HOME") || configHome + "/argvus/data"
    readonly property string systemRoot: Quickshell.env("ARGVUS_SYSTEM_CONFIG") || "/usr/share/argvus"
    readonly property color background: highContrast ? "#000000" : (themeObject ? themeObject.background : palette.window)
    readonly property color foreground: highContrast ? "#ffffff" : (themeObject ? themeObject.foreground : palette.windowText)
    readonly property color muted: highContrast ? "#cdcdcd" : (themeObject ? themeObject.muted : palette.placeholderText)
    readonly property color accent: highContrast ? "#ffdf70" : (themeObject ? themeObject.accent : palette.highlight)
    readonly property color selected: highContrast ? "#404040" : (themeObject ? themeObject.selected : palette.alternateBase)
    readonly property int radius: themeObject ? themeObject.radius : 0
    readonly property int controlHeight: 40
    readonly property int rowHeight: 48
    property string textFont: Qt.application.font.family
    property int windowRadius: radius
    property int configuredBorderWidth: 1
    readonly property int borderWidth: highContrast ? Math.max(1, configuredBorderWidth) : configuredBorderWidth
    readonly property bool home: queryText.trim() === "" && category === "" && !submenu
    readonly property string displayMode: {
        const mode = preferences && preferences.display_mode ? preferences.display_mode : "classic";
        return ["classic", "windowed_grid", "fullscreen_grid"].includes(mode) ? mode : "classic";
    }
    SystemPalette {
        id: palette
    }

    function iconSource(name) {
        if (!name)
            return "";
        if (!name.startsWith("argvus-") && !name.startsWith("sh.argvus."))
            return Quickshell.iconPath(name, true);
        return (lightIcons && Quickshell.iconPath(name + "-light", true)) || Quickshell.iconPath(name, true);
    }

    function canPinToDock(entry) {
        return dockSnapshot.floating === true && entry?.action?.kind === "application";
    }

    function pinToDock(entry) {
        if (!canPinToDock(entry) || dockPin.running)
            return;
        dockPin.command = ["qs", "-p", systemRoot + "/shell/qml/shell.qml", "ipc", "call",
            "dock", "pin", entry.action.value];
        dockPin.running = true;
    }
    function glyph(category) {
        const glyphs = {
            applications: "󰀻",
            windows: "󰖲",
            settings: "󰒓",
            actions: "󰕾",
            projects: "󰉋",
            ssh: "󰆍",
            files: "󰉋",
            help: "󰍉"
        };
        return glyphs[category] || glyphs.applications;
    }
    function tr(key) {
        return I18n.tr("launcher", "universal." + key);
    }
    function send(message) {
        if (ready)
            engine.write(JSON.stringify(message) + "\n");
    }
    function query() {
        sequence += 1;
        send({
            op: "query",
            sequence: sequence,
            query: queryText,
            category: category
        });
    }
    function updateQuery() {
        resetSelection = true;
        sequence += 1;
        status = "";
        debounce.restart();
    }
    function setQueryText(text) {
        if (queryText === text)
            return;
        queryText = text;
        updateQuery();
    }
    function focusSearch() {
        if (presentation.item)
            presentation.item.forceFocus();
    }
    function selectCategory(next) {
        if (category !== next) {
            category = next;
            resetSelection = true;
            send({op: "select_category", category: next});
            query();
        }
        focusSearch();
    }
    function navigateGrid(columns, dx, dy) {
        const next = GridNav.navigate(selectedIndex, results.length, columns, dx, dy);
        if (next !== selectedIndex) {
            selectedIndex = next;
            selectionEpoch += 1;
        }
    }
    function close() {
        if (!opened)
            return;
        opened = false;
        debounce.stop();
        sequence += 1;
        submenu = false;
        queryText = "";
        results = category === homeCategory ? homeResults : [];
        resetSelection = true;
        selectedIndex = 0;
        selectionEpoch += 1;
        // A suspended engine keeps the clients it already received.
        if (ready && supportsSuspend)
            send({op: "suspend"});
        else {
            lastClients = "";
            engine.running = false;
        }
    }
    function show() {
        if (opened)
            return;
        prepared = true;
        opened = true;
        status = "";
        if (ready) {
            send({op: "refresh"});
            synchronizeClients();
            query();
        } else {
            engine.running = true;
        }
        focusSearch();
    }
    function back() {
        if (submenu) {
            submenu = false;
            queryText = "";
            send({
                op: "back"
            });
            query();
        } else
            close();
    }
    function choose(index) {
        if (results[index])
            send({
                op: "activate",
                id: results[index].id
            });
    }
    property bool supportsSuspend: false
    property string lastClients: ""
    // Applications change only with the desktop files, so their entries are
    // built once and reused by every opening; windows are read while open.
    readonly property var applicationSnapshot: {
        let entries = [];
        for (const app of DesktopEntries.applications.values) {
            entries.push({
                id: "app:" + app.id,
                title: app.name,
                description: app.comment || app.genericName,
                icon: app.icon,
                category: "applications",
                keywords: app.keywords,
                action: {
                    kind: "application",
                    value: app.id
                }
            });
        }
        return entries;
    }
    readonly property var clientSnapshot: {
        if (!opened || !ready)
            return [];
        let entries = applicationSnapshot.slice();
        for (const window of Hyprland.toplevels.values) {
            // The window service expects the 0x prefix used by Hyprland IPC.
            const address = window.address.replace(/^0x/, "");
            if (!/^[0-9a-fA-F]{1,16}$/.test(address))
                continue;
            const appClass = window.lastIpcObject.class || "";
            const desktop = DesktopEntries.heuristicLookup(appClass);
            entries.push({
                id: "window:" + window.address,
                title: window.title || appClass,
                description: appClass,
                icon: desktop ? desktop.icon : "application-x-executable",
                category: "windows",
                keywords: [appClass],
                is_active: window.activated,
                usage_id: desktop ? desktop.id : "",
                action: {
                    kind: "window",
                    value: "0x" + address
                }
            });
        }
        return entries;
    }
    onClientSnapshotChanged: if (opened && ready)
        clientUpdates.restart()

    function synchronizeClients() {
        if (!opened || !ready)
            return;
        const message = JSON.stringify({op: "clients", entries: clientSnapshot}) + "\n";
        if (message !== lastClients) {
            lastClients = message;
            engine.write(message);
        }
    }
    function loadCatalog(name, contents) {
        if (!contents.trim())
            return;
        try {
            const catalogs = Object.assign({}, I18n.catalogs);
            catalogs[name + "/launcher"] = JSON.parse(contents);
            I18n.catalogs = catalogs;
            I18n.locale = locale;
        } catch (error) {
            console.warn("launcher catalog:", error);
        }
    }
    function receive(message) {
        if (message.event === "ready") {
            if (!ready && status === tr("engine_error"))
                status = "";
            const initializing = !ready;
            supportsSuspend = message.suspend === true;
            ready = true;
            const nextLocale = message.locale || "en-US";
            const localeChanged = root.locale !== nextLocale;
            root.locale = nextLocale;
            root.rightToLeft = message.rtl === true;
            I18n.locale = root.locale;
            preferences = message.settings;
            const saved = preferences.selected_category || "";
            const next = preferences.sources.includes(saved) ? saved : "";
            const changed = root.category !== next;
            root.category = next;
            if (opened && initializing)
                synchronizeClients();
            if (opened && (initializing || changed || localeChanged))
                query();
            if (!opened && supportsSuspend)
                send({op: "suspend"});
        } else if (opened && message.event === "results" && message.sequence === sequence) {
            const selectedId = results[selectedIndex] ? results[selectedIndex].id : "";
            // Keep categories contiguous, preserving relevance within each group.
            const groups = {}, order = [];
            for (const entry of message.entries) {
                if (!groups[entry.category]) {
                    groups[entry.category] = [];
                    order.push(entry.category);
                }
                groups[entry.category].push(entry);
            }
            let next = [];
            for (const group of order)
                next = next.concat(groups[group]);
            results = next;
            if (queryText.trim() === "" && !submenu) {
                homeResults = next;
                homeCategory = category;
            }
            const previous = resetSelection ? -1 : results.findIndex(entry => entry.id === selectedId);
            resetSelection = false;
            const index = previous >= 0 ? previous : 0;
            selectedIndex = index;
            selectionEpoch += 1;
        } else if (opened && message.event === "submenu") {
            submenu = true;
            queryText = "";
            query();
        } else if (message.event === "close")
            close();
        else if (opened && message.event === "error") {
            status = message.message;
            synchronizeClients();
        } else if (opened && message.event === "activate") {
            const action = message.action;
            if (action.kind === "application") {
                const app = DesktopEntries.byId(action.value);
                if (app && !app.noDisplay) {
                    // The engine sends the language saved now: this resident
                    // process keeps the environment of the login, so a
                    // language changed since then would not reach the app.
                    if (message.environment) {
                        applicationProcess.command = app.command;
                        applicationProcess.workingDirectory = app.workingDirectory;
                        applicationProcess.environment = message.environment;
                        applicationProcess.startDetached();
                    } else
                        app.execute();
                    close();
                } else
                    status = tr("action_error");
            } else if (action.kind === "window") {
                const window = Hyprland.toplevels.values.find(window => window.address.replace(/^0x/, "") === action.value.replace(/^0x/, ""));
                if (window && window.wayland) {
                    window.wayland.activate();
                    close();
                } else {
                    status = tr("action_error");
                    synchronizeClients();
                }
            }
        }
    }
    IpcHandler {
        target: "launcher"
        function toggle(): void {
            if (root.opened)
                root.close();
            else
                root.show();
        }
        function openPanel(): void {
            root.show();
        }
        function state(): string {
            return JSON.stringify({
                opened: root.opened,
                ready: root.ready,
                count: root.results.length,
                status: root.status
            });
        }
        function hide(): void {
            root.close();
        }
    }
    IpcHandler {
        target: "theme"
        function reload(): void {
            themeFile.reload();
        }
    }
    FileView {
        id: effectsFile
        path: root.configHome + "/argvus/config/effects.json"
        printErrors: false
        watchChanges: true
        onFileChanged: reload()
    }
    FileView {
        id: iconMode
        path: root.dataHome + "/.gtk-mode"
        printErrors: false
        watchChanges: true
        onFileChanged: reload()
    }
    // Starts applications detached, like DesktopEntry.execute(), with the
    // language variables the engine sends. Quickshell 0.3 does not convert a
    // context object passed to Quickshell.execDetached().
    Process {
        id: applicationProcess
    }
    Timer {
        id: reconnectDock
        interval: 1000
        onTriggered: if (root.opened) dockWatch.running = true
    }
    Process {
        id: dockWatch
        running: root.opened
        command: ["argvus", "windows", "watch", "--json"]
        stdout: SplitParser {
            onRead: function(line) {
                try {
                    const snapshot = JSON.parse(line);
                    root.dockSnapshot = snapshot.error ? {} : snapshot;
                } catch (error) {
                    root.dockSnapshot = {};
                }
            }
        }
        onExited: {
            root.dockSnapshot = {};
            if (root.opened)
                reconnectDock.restart();
        }
    }
    Process {
        id: dockPin
        stdout: StdioCollector { id: dockPinResult }
        onExited: function(code) {
            root.status = code === 0 && dockPinResult.text.trim() === "true" ? "" : root.tr("action_error");
        }
    }

    FileView {
        path: root.dataHome + "/generated/fonts.conf"
        printErrors: false
        watchChanges: true
        onFileChanged: reload()
        onTextChanged: {
            let family = "";
            for (const line of text().split(/\r?\n/)) {
                const separator = line.indexOf("=");
                if (separator > 0 && line.slice(0, separator).trim() === "apps_family")
                    family = line.slice(separator + 1).trim();
            }
            root.textFont = family || Qt.application.font.family;
        }
    }
    FileView {
        id: themeFile
        path: root.configHome + "/argvus/data/generated/theme/current/launcher/Theme.qml"
        printErrors: false
        onTextChanged: {
            try {
                const next = Qt.createQmlObject(text(), root, "launcherTheme");
                const previous = root.themeObject;
                root.themeObject = next;
                if (previous)
                    previous.destroy();
            } catch (error) {
                console.warn("launcher theme:", error);
            }
        }
    }
    FileView {
        id: bordersFile
        path: root.dataHome + "/.borders"
        printErrors: false
        watchChanges: true
        onFileChanged: reload()
        onTextChanged: {
            const settings = {};
            for (const line of text().split(/\r?\n/)) {
                const parts = line.split("=").map(part => part.trim());
                if (parts.length === 2)
                    settings[parts[0]] = parts[1];
            }
            const configuredRounding = Number(settings.rounding);
            const configuredThickness = Number(settings.thickness);
            root.windowRadius = settings.rounded === "1" ? Math.max(2, Math.min(10, Number.isFinite(configuredRounding) ? configuredRounding : root.radius)) : 0;
            root.configuredBorderWidth = Math.max(0, Math.min(10, Number.isFinite(configuredThickness) ? configuredThickness : 1));
        }
    }
    FileView {
        path: root.configHome + "/argvus/config/launcher.json"
        printErrors: false
        watchChanges: true
        onFileChanged: {
            reload();
            root.send({
                op: "refresh"
            });
        }
    }
    FileView {
        path: root.catalogRoot + "/en-US/launcher.json"
        onTextChanged: root.loadCatalog("en-US", text())
    }
    FileView {
        path: root.catalogRoot + "/" + root.locale + "/launcher.json"
        onTextChanged: root.loadCatalog(root.locale, text())
    }
    Process {
        id: engine
        command: ["argvus", "launcher-engine", "serve"]
        stdinEnabled: true
        Component.onCompleted: running = root.opened
        stdout: SplitParser {
            onRead: data => {
                try {
                    root.receive(JSON.parse(data));
                } catch (error) {
                    console.warn("launcher protocol:", error);
                }
            }
        }
        onExited: function(code) {
            root.ready = false;
            root.lastClients = "";
            if (root.opened) {
                if (code !== 0)
                    root.status = root.tr("engine_error");
                engineRestart.restart();
            }
        }
    }
    // Prepare the engine and the presentation shortly after the service
    // starts, away from the busiest part of the login.
    Timer {
        interval: 3000
        running: !root.prepared
        onTriggered: {
            root.prepared = true;
            if (!engine.running)
                engine.running = true;
        }
    }
    Timer {
        id: engineRestart
        interval: 250
        onTriggered: if (root.opened)
            engine.running = true
    }
    Timer {
        id: clientUpdates
        interval: 50
        onTriggered: root.synchronizeClients()
    }
    Timer {
        id: debounce
        interval: 55
        onTriggered: root.query()
    }

    PanelWindow {
        id: overlay
        visible: root.opened
        screen: Hyprland.focusedMonitor ? Quickshell.screens.find(screen => screen.name === Hyprland.focusedMonitor.name) || Quickshell.screens[0] : Quickshell.screens[0]
        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }
        exclusionMode: ExclusionMode.Ignore
        exclusiveZone: 0
        color: "transparent"
        WlrLayershell.namespace: "argvus-launcher"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
        onVisibleChanged: if (visible)
            root.focusSearch()
        Shortcut {
            sequence: "Ctrl+D"
            enabled: root.opened && !dockPin.running && root.canPinToDock(root.results[root.selectedIndex])
            onActivated: root.pinToDock(root.results[root.selectedIndex])
        }
        MouseArea {
            anchors.fill: parent
            onClicked: root.close()
        }
        Loader {
            id: presentation
            anchors.fill: parent
            active: root.opened || root.prepared
            sourceComponent: root.displayMode === "classic" ? classicMode : gridMode
            onLoaded: root.focusSearch()
        }
        Component {
            id: classicMode
            Item {
                function forceFocus() { panel.forceFocus(); }
                Rectangle {
                    id: panel
                    function forceFocus() { search.forceActiveFocus(); }
                    LayoutMirroring.enabled: root.rightToLeft
                    LayoutMirroring.childrenInherit: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: Math.max(24, (overlay.height - height) * 0.35)
                    width: Math.min(720, overlay.width - 32)
                    height: Math.min(560, overlay.height - 48)
                    Keys.onEscapePressed: root.back()
                    radius: root.windowRadius
                    color: root.background
                    border.color: root.borderWidth > 0 ? root.accent : "transparent"
                    border.width: root.borderWidth
                    MouseArea {
                        anchors.fill: parent
                    }
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 8
                        RowLayout {
                            Layout.fillWidth: true
                            Layout.bottomMargin: 4
                            RowLayout {
                                Layout.fillWidth: true
                                layoutDirection: Qt.LeftToRight
                                LayoutMirroring.enabled: false
                                spacing: 14

                                Label {
                                    text: "ARGVUS"
                                    color: 0.299 * root.accent.r + 0.587 * root.accent.g + 0.114 * root.accent.b >= 128 / 255 ? "black" : "white"
                                    font.family: "monospace"
                                    font.bold: true
                                    font.pixelSize: 21
                                    leftPadding: 10
                                    rightPadding: 10
                                    topPadding: 2
                                    bottomPadding: 2
                                    background: Rectangle {
                                        color: root.accent
                                    }
                                }
                                Label {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 0
                                    text: "Launcher"
                                    color: root.foreground
                                    font.family: "monospace"
                                    font.bold: true
                                    font.pixelSize: 24
                                    elide: Text.ElideRight
                                }
                            }
                            Button {
                                id: configureButton
                                text: "󰒓"
                                Layout.preferredWidth: 28
                                Layout.preferredHeight: 28
                                palette.buttonText: root.foreground
                                background: Rectangle {
                                    color: configureButton.hovered ? root.selected : "transparent"
                                    radius: root.windowRadius
                                    border.color: configureButton.activeFocus ? root.accent : "transparent"
                                }
                                font.family: "Symbols Nerd Font Mono"
                                font.pixelSize: 18
                                Accessible.name: root.tr("configure")
                                ToolTip.visible: hovered
                                ToolTip.text: root.tr("configure")
                                onClicked: root.send({
                                    op: "configure"
                                })
                            }
                        }
                        GridLayout {
                            Layout.fillWidth: true
                            columns: panel.width < 640 ? 1 : 2
                            columnSpacing: 8
                            rowSpacing: 8
                            TextField {
                                id: search
                                Layout.fillWidth: true
                                font.family: root.textFont
                                font.pixelSize: 14
                                Layout.preferredHeight: root.controlHeight
                                leftPadding: 12
                                rightPadding: 12
                                color: root.foreground
                                placeholderTextColor: root.muted
                                selectionColor: root.highContrast ? root.accent : search.palette.highlight
                                selectedTextColor: root.highContrast ? root.background : search.palette.highlightedText
                                placeholderText: root.submenu ? root.tr("choose_device") : root.tr("placeholder")
                                background: Rectangle {
                                    color: root.selected
                                    radius: root.windowRadius > 0 ? Math.min(4, root.windowRadius) : 0
                                    border.width: root.borderWidth
                                    border.color: root.accent
                                }
                                text: root.queryText
                                onTextEdited: {
                                    root.setQueryText(text);
                                }
                                Keys.onPressed: event => {
                                    if (event.key === Qt.Key_Down) {
                                        view.currentIndex = Math.min(root.results.length - 1, view.currentIndex + 1);
                                        event.accepted = true;
                                    } else if (event.key === Qt.Key_Up) {
                                        view.currentIndex = Math.max(0, view.currentIndex - 1);
                                        event.accepted = true;
                                    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                                        root.choose(view.currentIndex);
                                        event.accepted = true;
                                    } else if (event.key === Qt.Key_Escape) {
                                        root.back();
                                        event.accepted = true;
                                    } else if (event.key === Qt.Key_F && (event.modifiers & Qt.ControlModifier)) {
                                        if (root.results[view.currentIndex])
                                            root.send({
                                                op: "favorite",
                                                id: root.results[view.currentIndex].id
                                            });
                                        event.accepted = true;
                                    }
                                }
                            }
                            CategoryPicker {
                                launcher: root
                                Layout.preferredWidth: panel.width < 640 ? -1 : 184
                                Layout.fillWidth: panel.width < 640
                                visible: !root.submenu
                            }
                        }
                        ListView {
                            id: view
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            clip: true
                            model: root.results
                            spacing: 0
                            currentIndex: root.selectedIndex
                            reuseItems: true
                            Connections {
                                target: root
                                function onSelectionEpochChanged() {
                                    view.currentIndex = root.selectedIndex;
                                }
                            }
                            boundsBehavior: Flickable.StopAtBounds
                            ScrollBar.vertical: ScrollBar {}
                            onCurrentIndexChanged: root.selectedIndex = currentIndex
                            delegate: Item {
                                id: resultRow
                                Accessible.role: Accessible.ListItem
                                Accessible.name: resultRow.modelData.title || resultRow.modelData.label || ""
                                Accessible.selected: view.currentIndex === resultRow.index
                                Accessible.onPressAction: root.choose(resultRow.index)
                                readonly property int groupHeight: index <= 0 || !root.results[index - 1] || root.results[index - 1].category !== resultRow.modelData.category ? 30 : 0
                                required property var modelData
                                required property int index
                                width: view.width
                                height: root.rowHeight + groupHeight
                                Label {
                                    font.family: root.textFont
                                    height: parent.groupHeight
                                    visible: height > 0
                                    text: resultRow.modelData.category === "windows" && search.text.trim() === "" && root.preferences.show_open_now === true && root.category !== "windows" ? root.tr("open_now") : root.tr("source_" + resultRow.modelData.category)
                                    color: root.muted
                                    font.pixelSize: 12
                                    verticalAlignment: Text.AlignVCenter
                                }
                                Rectangle {
                                    anchors.fill: parent
                                    anchors.topMargin: parent.groupHeight
                                    radius: root.windowRadius > 0 ? Math.min(4, root.windowRadius) : 0
                                    color: view.currentIndex === resultRow.index ? root.selected : "transparent"
                                    border.width: 0
                                    border.color: root.accent
                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.margins: 7
                                        spacing: 10
                                        Label {
                                            font.family: root.textFont
                                            text: view.currentIndex === resultRow.index ? ">" : " "
                                            color: root.accent
                                            Layout.preferredWidth: 12
                                        }
                                        Image {
                                            id: resultIcon
                                            source: root.iconSource(resultRow.modelData.icon)
                                            visible: root.preferences.show_icons !== false && source.toString() !== "" && status !== Image.Error
                                            sourceSize.width: 24
                                            sourceSize.height: 24
                                            Layout.preferredWidth: 24
                                            Layout.preferredHeight: 24
                                        }
                                        Label {
                                            visible: root.preferences.show_icons !== false && !resultIcon.visible
                                            text: root.glyph(resultRow.modelData.category)
                                            font.family: "Symbols Nerd Font Mono"
                                            font.pixelSize: 24
                                            color: root.accent
                                            Layout.preferredWidth: 24
                                        }
                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 2
                                            Label {
                                                font.family: root.textFont
                                                Layout.fillWidth: true
                                                text: resultRow.modelData.title
                                                color: root.foreground
                                                font.pixelSize: 14
                                                elide: Text.ElideRight
                                            }
                                            Label {
                                                font.family: root.textFont
                                                Layout.fillWidth: true
                                                text: resultRow.modelData.description
                                                color: root.muted
                                                font.pixelSize: 12
                                                elide: Text.ElideMiddle
                                            }
                                        }
                                        ToolButton {
                                            id: pinButton
                                            visible: root.canPinToDock(resultRow.modelData)
                                            enabled: !dockPin.running
                                            Layout.preferredWidth: 32
                                            Layout.preferredHeight: 32
                                            palette.buttonText: root.foreground
                                            padding: 0
                                            font.family: "Symbols Nerd Font Mono"
                                            font.pixelSize: 22
                                            text: "󰐃"
                                            Accessible.name: root.dockSnapshot.labels?.pin || ""
                                            ToolTip.visible: hovered
                                            ToolTip.text: pinButton.Accessible.name + " (Ctrl+D)"
                                            onClicked: root.pinToDock(resultRow.modelData)
                                        }
                                        ToolButton {
                                            id: favoriteToggle
                                            Layout.preferredWidth: 32
                                            Layout.preferredHeight: 32
                                            palette.buttonText: root.foreground
                                            background: Rectangle {
                                                color: favoriteToggle.hovered || favoriteToggle.activeFocus ? root.selected : "transparent"
                                                radius: Math.min(4, root.windowRadius)
                                            }
                                            padding: 0
                                            font.family: "Symbols Nerd Font Mono"
                                            font.pixelSize: 22
                                            text: root.preferences.favorites.includes(resultRow.modelData.id) ? "󰓎" : "󰓒"
                                            Accessible.name: root.tr("favorite")
                                            onClicked: root.send({
                                                op: "favorite",
                                                id: resultRow.modelData.id
                                            })
                                        }
                                    }
                                    MouseArea {
                                        anchors.fill: parent
                                        anchors.rightMargin: root.canPinToDock(resultRow.modelData) ? 90 : 50
                                        hoverEnabled: true
                                        onEntered: view.currentIndex = resultRow.index
                                        onClicked: root.choose(resultRow.index)
                                    }
                                }
                            }
                            Label {
                                font.family: root.textFont
                                anchors.centerIn: parent
                                visible: root.results.length === 0
                                text: root.ready ? root.tr("empty") : root.tr("loading")
                                color: root.muted
                            }
                        }
                        Label {
                            font.family: root.textFont
                            visible: root.home && favoriteRepeater.count > 0
                            text: root.tr("favorites")
                            color: root.muted
                        }
                        Flickable {
                            id: favoritesStrip
                            visible: root.home && favoriteRepeater.count > 0
                            Layout.fillWidth: true
                            clip: true
                            Layout.preferredHeight: root.controlHeight
                            contentWidth: favoritesRow.width
                            contentHeight: height
                            boundsBehavior: Flickable.StopAtBounds
                            ScrollBar.horizontal: ScrollBar {}
                            Row {
                                id: favoritesRow
                                spacing: 8
                                Repeater {
                                    id: favoriteRepeater
                                    model: root.home ? root.results.filter(entry => root.preferences.favorites.includes(entry.id)).slice(0, 8) : []
                                    delegate: Button {
                                        id: favoriteButton
                                        required property var modelData
                                        width: 200
                                        font.family: root.textFont
                                        font.pixelSize: 14
                                        palette.buttonText: root.foreground
                                        background: Rectangle {
                                            color: favoriteButton.hovered || favoriteButton.activeFocus ? root.selected : root.background
                                            radius: Math.min(4, root.windowRadius)
                                            border.width: root.borderWidth
                                            border.color: favoriteButton.activeFocus ? root.accent : root.muted
                                        }
                                        onActiveFocusChanged: if (activeFocus)
                                            favoritesStrip.contentX = Math.max(0, Math.min(x, favoritesStrip.contentWidth - favoritesStrip.width))
                                        height: root.controlHeight
                                        text: modelData.title
                                        icon.source: root.preferences.show_icons === false ? "" : root.iconSource(modelData.icon)
                                        display: AbstractButton.TextBesideIcon
                                        onClicked: root.send({
                                            op: "activate",
                                            id: modelData.id
                                        })
                                    }
                                }
                            }
                        }
                        Label {
                            font.family: root.textFont
                            Layout.fillWidth: true
                            visible: root.status !== ""
                            text: root.status
                            color: root.foreground
                            wrapMode: Text.Wrap
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 1
                            color: root.muted
                            opacity: 0.35
                        }
                        Label {
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                            font.family: root.textFont
                            text: root.tr("hints")
                            color: root.muted
                            font.pixelSize: 12
                        }
                    }
                }
            }
        }
        Component {
            id: gridMode
            GridMode {
                launcher: root
                fullscreen: root.displayMode === "fullscreen_grid"
            }
        }
    }
}
