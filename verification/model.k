import std;
import vector_raster from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let y2s: i64[3] = [0, 2, 4];
    for wi in 0..2 {
        for yi in 0..3 {
            for swap in 0..2 {
                let w: i64 = if wi == 0 { 0 } else { 8 };
                let y2 = y2s[yi];
                let x1:  i64 = if swap == 0 { 4 } else { 0 };
                let y1:  i64 = if swap == 0 { 0 } else { y2 };
                let x2:  i64 = if swap == 0 { 0 } else { 4 };
                let fy2: i64 = if swap == 0 { y2 } else { 0 };
                var t = vector_raster::RasterTriangle { width: w, height: 8, x0: 0, y0: 0, x1: x1, y1: y1, x2: x2, y2: fy2 };
                let res = vector_raster::raster_path(t);
                let exp = (w > 0) && (y2 != 0);
                let post = if exp {
                    res.rc == 0 && res.area2 == 4 * y2 && res.covered_pixels > 0
                } else {
                    res.rc > 0 && res.covered_pixels == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
