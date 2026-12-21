namespace dsp_envelope;

import std;
import .internal.dsp_envelope_core;

struct EnvelopeSpec {
    t_ms:          i64 = 50,
    attack_ms:     i64 = 100,
    decay_ms:      i64 = 100,
    sustain_milli: i64 = 600,
}

struct EnvelopeOut {
    ok:          bool = false,
    rc:          i64  = 0,
    level_milli: i64  = 0,
    stage:       i64  = 0,
}

inline fn envelope_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_envelope_timing"; }
    if rc == 2 { return "sustain_out_of_range"; }
    return "unknown_error";
}

inline fn next_level(req: EnvelopeSpec&) -> EnvelopeOut {
    if req.t_ms < 0 || req.attack_ms <= 0 || req.decay_ms <= 0 {
        return EnvelopeOut { ok: false, rc: 1, .. };
    }
    if req.sustain_milli < 0 || req.sustain_milli > 1000 {
        return EnvelopeOut { ok: false, rc: 2, .. };
    }
    let lv = dsp_envelope_core::adsr_level(req.t_ms, req.attack_ms, req.decay_ms, req.sustain_milli);
    let st: i64 = if req.t_ms < req.attack_ms { 0 } else if req.t_ms < req.attack_ms + req.decay_ms { 1 } else { 2 };
    return EnvelopeOut { ok: true, rc: 0, level_milli: lv, stage: st };
}
