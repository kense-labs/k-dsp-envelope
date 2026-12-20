import std;
import dsp_envelope from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts:   i64[4] = [-10, 50, 150, 250];
    let suss: i64[2] = [600, 1200];
    for ti in 0..4 {
        for si in 0..2 {
            let t = ts[ti];
            let sus = suss[si];
            var ev = dsp_envelope::EnvelopeSpec { t_ms: t, attack_ms: 100, decay_ms: 100, sustain_milli: sus };
            let res = dsp_envelope::next_level(ev);
            let exp = (t >= 0) && (sus <= 1000);
            let post = if exp {
                res.rc == 0 && res.level_milli >= 0 && res.level_milli <= 1000
            } else {
                res.rc > 0 && res.level_milli == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
