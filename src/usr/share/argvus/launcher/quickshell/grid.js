.pragma library

// Spatial navigation for the grid modes; kept free of QML state so it can be
// exercised by the automated QML test suite.
function navigate(current, count, columns, dx, dy) {
    if (count <= 0)
        return current;
    var columnCount = Math.max(1, columns);
    var next = current;
    if (dy < 0)
        next = Math.max(0, current - columnCount);
    else if (dy > 0)
        next = Math.min(count - 1, current + columnCount);
    else if (dx < 0 && current % columnCount > 0)
        next = current - 1;
    else if (dx > 0 && current % columnCount < columnCount - 1 && current + 1 < count)
        next = current + 1;
    return next;
}
