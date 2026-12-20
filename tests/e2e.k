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
    assert(dsp_envelope::envelope_diagnostic(0) == "ok");
    assert(dsp_envelope::envelope_diagnostic(1) == "invalid_envelope_timing");
    assert(dsp_envelope::envelope_diagnostic(2) == "sustain_out_of_range");
    assert(dsp_envelope::envelope_diagnostic(99) == "unknown_error");
    var cov_s_1 = dsp_envelope::EnvelopeSpec { t_ms: -1, attack_ms: 100, decay_ms: 100, sustain_milli: 600 };
    let cov_r_1 = dsp_envelope::next_level(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_dec = dsp_envelope::EnvelopeSpec { t_ms: 150, attack_ms: 100, decay_ms: 100, sustain_milli: 600 };
    let cov_rd = dsp_envelope::next_level(cov_dec);
    assert(cov_rd.ok && cov_rd.stage == 1 && cov_rd.level_milli == 800);
    var cov_sus = dsp_envelope::EnvelopeSpec { t_ms: 300, attack_ms: 100, decay_ms: 100, sustain_milli: 600 };
    let cov_rs = dsp_envelope::next_level(cov_sus);
    assert(cov_rs.ok && cov_rs.stage == 2 && cov_rs.level_milli == 600);
    print("E2E OK");
}
