import QtQuick
import QtTest
import "../../src/usr/share/argvus/launcher/quickshell" as Launcher

TestCase {
    id: testCase
    name: "CategoryPicker"

    QtObject {
        id: state
        property var preferences: ({sources: ["applications", "files"]})
        property string category: "applications"
        property color foreground: "white"
        property color muted: "gray"
        property color accent: "blue"
        property color selected: "black"
        property color background: "black"
        property string textFont: "sans-serif"
        property int windowRadius: 4
        property int borderWidth: 1
        property int controlHeight: 40

        function tr(key) { return key; }
        function selectCategory(next) { category = next; }
    }

    Launcher.CategoryPicker {
        id: picker
        launcher: state
    }

    function test_enabled_filters_can_be_selected() {
        compare(picker.model, ["", "applications", "files"]);
        compare(picker.currentIndex, 1);
        picker.activated(2);
        compare(state.category, "files");
        state.category = "files";
        compare(picker.currentIndex, 2);
        compare(picker.displayText, "source_files");
        state.preferences = ({sources: ["applications"]});
        compare(picker.model, ["", "applications"]);
        compare(picker.currentIndex, 0);
    }
}
