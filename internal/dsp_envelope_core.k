namespace dsp_envelope_core;

import std;

inline fn adsr_level(t: i64, atk: i64, dec: i64, sus: i64) -> i64 {
    if t < atk {
        return (t * 1000) / atk;
    }
    if t < atk + dec {
        let dt = t - atk;
        return 1000 - ((1000 - sus) * dt) / dec;
    }
    return sus;
}
