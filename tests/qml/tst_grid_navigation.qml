import QtQuick
import QtTest
import "../../src/usr/share/argvus/launcher/quickshell/grid.js" as GridNav

TestCase {
    name: "GridNavigation"

    function test_vertical_uses_the_current_column_count() {
        compare(GridNav.navigate(2, 12, 4, 0, 1), 6);
        compare(GridNav.navigate(6, 12, 4, 0, -1), 2);
        // A narrower surface has fewer columns, so the same key moves less far.
        compare(GridNav.navigate(2, 12, 2, 0, 1), 4);
    }

    function test_horizontal_stays_inside_the_current_row() {
        compare(GridNav.navigate(4, 12, 4, 1, 0), 5);
        compare(GridNav.navigate(4, 12, 4, -1, 0), 4);
        compare(GridNav.navigate(7, 12, 4, 1, 0), 7);
        compare(GridNav.navigate(5, 12, 4, -1, 0), 4);
    }

    function test_navigation_clamps_to_available_results() {
        compare(GridNav.navigate(8, 10, 4, 0, 1), 9);
        compare(GridNav.navigate(0, 10, 4, 0, -1), 0);
        compare(GridNav.navigate(0, 0, 4, 0, 1), 0);
    }

    function test_last_partial_row_does_not_wrap() {
        compare(GridNav.navigate(9, 10, 4, 1, 0), 9);
        compare(GridNav.navigate(8, 10, 4, 0, 1), 9);
    }
}
