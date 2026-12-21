namespace science_odeevent;

import std;
import .internal.science_odeevent_core;

struct EventResult {
    ok:      bool = false,
    rc:      i64  = 0,
    found:   bool = false,
    t_cross: f64  = 0.0,
    segment: i64  = -1,
}

inline fn odeevent_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid direction or trajectory length"; }
    return "timestamps not strictly increasing";
}

// dir: -1=falling, 0=either, 1=rising crossing of y == level
inline fn detect_crossing(ts: const f64[:], ys: const f64[:], level: f64, dir: i64) -> EventResult {
    if dir < -1 || dir > 1 || ts.len < 2 || ys.len != ts.len {
        return EventResult { ok: false, rc: 1, .. };
    }
    for i in 1..ts.len {
        if ts[i] <= ts[i - 1] {
            return EventResult { ok: false, rc: 2, .. };
        }
    }
    for i in 0..(ts.len - 1) {
        let g0 = ys[i] - level;
        let g1 = ys[i + 1] - level;
        if science_odeevent_core::dir_matches(g0, g1, dir) {
            let frac = (-g0) / (g1 - g0);
            let tc = ts[i] + frac * (ts[i + 1] - ts[i]);
            return EventResult { ok: true, rc: 0, found: true, t_cross: tc, segment: i };
        }
    }
    return EventResult { ok: true, rc: 0, found: false, t_cross: 0.0, segment: -1 };
}
