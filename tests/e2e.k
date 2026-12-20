import std;
import math;
import science_odeevent from "..";

fn main() {
    let ts = [0.0, 1.0, 2.0, 3.0];
    let ys = [-2.0, 2.0, 0.0, -4.0];
    let up = science_odeevent::detect_crossing(ts[..], ys[..], 0.0, 1);
    assert(up.ok && up.found && abs(up.t_cross - 0.5) < 1.0e-12 && up.segment == 0);
    let dn = science_odeevent::detect_crossing(ts[..], ys[..], 0.0, -1);
    assert(dn.ok && dn.found && abs(dn.t_cross - 2.0) < 1.0e-12 && dn.segment == 1);

    let bad = science_odeevent::detect_crossing(ts[..], ys[..], 0.0, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(science_odeevent::odeevent_diagnostic(bad.rc) == "invalid direction or trajectory length");
    print("E2E OK");
}
