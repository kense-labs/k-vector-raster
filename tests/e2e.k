import std;
import vector_raster from "..";

fn main() {
    var t = vector_raster::RasterTriangle { width: 8, height: 8, x0: 0, y0: 0, x1: 4, y1: 0, x2: 0, y2: 4 };
    let r = vector_raster::raster_path(t);
    assert(r.ok && r.rc == 0 && r.area2 == 16 && r.covered_pixels == 15);

    var deg = vector_raster::RasterTriangle { width: 8, height: 8, x0: 0, y0: 0, x1: 2, y1: 2, x2: 4, y2: 4 };
    let e = vector_raster::raster_path(deg);
    assert(!e.ok && e.rc == 2);
    assert(vector_raster::raster_diagnostic(e.rc) == "degenerate_zero_area_triangle");

    var ccw = vector_raster::RasterTriangle { width: 8, height: 8, x0: 0, y0: 0, x1: 0, y1: 4, x2: 4, y2: 0 };
    let r2 = vector_raster::raster_path(ccw);
    assert(r2.ok && r2.covered_pixels == 15);
    assert(vector_raster::raster_diagnostic(0) == "ok");
    assert(vector_raster::raster_diagnostic(1) == "invalid_canvas_size");
    assert(vector_raster::raster_diagnostic(2) == "degenerate_zero_area_triangle");
    assert(vector_raster::raster_diagnostic(99) == "unknown_error");
    var cov_s_1 = vector_raster::RasterTriangle { width: 0, height: 8, x0: 0, y0: 0, x1: 4, y1: 0, x2: 0, y2: 4 };
    let cov_r_1 = vector_raster::raster_path(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
