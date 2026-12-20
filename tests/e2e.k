import std;
import dsp_envelope from "..";

fn main() {
    var e1 = dsp_envelope::EnvelopeSpec { t_ms: 50, attack_ms: 100, decay_ms: 100, sustain_milli: 600 };
    let r = dsp_envelope::next_level(e1);
    assert(r.ok && r.level_milli == 500 && r.stage == 0);

    var bad = dsp_envelope::EnvelopeSpec { t_ms: 50, attack_ms: 100, decay_ms: 100, sustain_milli: 1200 };
    let e = dsp_envelope::next_level(bad);
    assert(!e.ok && e.rc == 2);
    assert(dsp_envelope::envelope_diagnostic(e.rc) == "sustain_out_of_range");
    print("E2E OK");
}
