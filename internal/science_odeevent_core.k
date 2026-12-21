namespace science_odeevent_core;

import std;

inline fn dir_matches(g0: f64, g1: f64, dir: i64) -> bool {
    if dir == 1 { return g0 < 0.0 && g1 >= 0.0; }
    if dir == -1 { return g0 > 0.0 && g1 <= 0.0; }
    return (g0 < 0.0 && g1 >= 0.0) || (g0 > 0.0 && g1 <= 0.0);
}
