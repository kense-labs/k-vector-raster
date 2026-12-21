namespace vector_raster;

import std;
import .internal.vector_raster_core;

struct RasterTriangle {
    width:  i64 = 8,
    height: i64 = 8,
    x0:     i64 = 0,
    y0:     i64 = 0,
    x1:     i64 = 4,
    y1:     i64 = 0,
    x2:     i64 = 0,
    y2:     i64 = 4,
}

struct RasterResult {
    ok:             bool = false,
    rc:             i64  = 0,
    covered_pixels: i64  = 0,
    area2:          i64  = 0,
}

inline fn raster_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_canvas_size"; }
    if rc == 2 { return "degenerate_zero_area_triangle"; }
    return "unknown_error";
}

inline fn raster_path(req: RasterTriangle&) -> RasterResult {
    if req.width <= 0 || req.height <= 0 || req.width > 64 || req.height > 64 {
        return RasterResult { ok: false, rc: 1, .. };
    }
    let area2 = vector_raster_core::edge_fn(req.x0, req.y0, req.x1, req.y1, req.x2, req.y2);
    if area2 == 0 {
        return RasterResult { ok: false, rc: 2, .. };
    }
    let cov = vector_raster_core::raster_triangle(req.width, req.height, req.x0, req.y0, req.x1, req.y1, req.x2, req.y2);
    return RasterResult { ok: true, rc: 0, covered_pixels: cov, area2: abs(area2) };
}
