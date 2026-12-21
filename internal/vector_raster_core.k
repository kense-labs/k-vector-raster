namespace vector_raster_core;

import std;

inline fn edge_fn(ax: i64, ay: i64, bx: i64, by: i64, px: i64, py: i64) -> i64 {
    return (px - ax) * (by - ay) - (py - ay) * (bx - ax);
}

inline fn raster_triangle(w: i64, h: i64, x0: i64, y0: i64, x1: i64, y1: i64, x2: i64, y2: i64) -> i64 {
    let area2 = edge_fn(x0, y0, x1, y1, x2, y2);
    var covered: i64 = 0;
    for y in 0..h {
        for x in 0..w {
            let e0 = edge_fn(x0, y0, x1, y1, x, y);
            let e1 = edge_fn(x1, y1, x2, y2, x, y);
            let e2 = edge_fn(x2, y2, x0, y0, x, y);
            if area2 > 0 {
                if e0 >= 0 && e1 >= 0 && e2 >= 0 { covered += 1; }
            } else {
                if e0 <= 0 && e1 <= 0 && e2 <= 0 { covered += 1; }
            }
        }
    }
    return covered;
}
