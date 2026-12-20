import std;
import math;
import science_odeevent from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts = [0.0, 1.0, 2.0];
    let ys = [-1.0, 1.0, -1.0];
    for dir in -2..3 {
        for lvl_i in 0..3 {
            let lvl = (lvl_i * 1.0) - 0.5; // -0.5, 0.5, 1.5
            let res = science_odeevent::detect_crossing(ts[..], ys[..], lvl, dir);
            let exp = dir >= -1 && dir <= 1;
            var post = !exp && res.rc == 1;
            if exp {
                let should_find = lvl <= 1.0;
                post = res.rc == 0 && res.found == should_find && (!res.found || (res.t_cross >= 0.0 && res.t_cross <= 2.0));
            }
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
