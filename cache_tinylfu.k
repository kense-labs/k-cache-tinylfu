namespace cache_tinylfu;

import std;
import .internal.cache_tinylfu_core;

struct TinyLfu {
    row1: i64[16] = [0; 16],
    row2: i64[16] = [0; 16],
}

struct AdmitDecision {
    ok:          bool = false,
    rc:          i64  = 0,
    admitted:    bool = false,
    cand_freq:   i64  = 0,
    victim_freq: i64  = 0,
}

inline fn tinylfu_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid candidate or victim key";
}

inline fn record_access(tf: TinyLfu&, key: i64) -> bool {
    if key <= 0 { return false; }
    let i1 = cache_tinylfu_core::cms_h1(key);
    let i2 = cache_tinylfu_core::cms_h2(key);
    if tf.row1[i1] < 15 { tf.row1[i1] += 1; }
    if tf.row2[i2] < 15 { tf.row2[i2] += 1; }
    return true;
}

inline fn estimate(tf: TinyLfu&, key: i64) -> i64 {
    let a = tf.row1[cache_tinylfu_core::cms_h1(key)];
    let b = tf.row2[cache_tinylfu_core::cms_h2(key)];
    return if a < b { a } else { b };
}

inline fn admit_key(tf: TinyLfu&, candidate: i64, victim: i64) -> AdmitDecision {
    if candidate <= 0 || victim <= 0 {
        return AdmitDecision { ok: false, rc: 1, admitted: false, cand_freq: 0, victim_freq: 0 };
    }
    let cand_est = estimate(tf, candidate);
    let vic_est = estimate(tf, victim);
    if cand_est > vic_est {
        return AdmitDecision { ok: true, rc: 0, admitted: true, cand_freq: cand_est, victim_freq: vic_est };
    }
    return AdmitDecision { ok: true, rc: 0, admitted: false, cand_freq: cand_est, victim_freq: vic_est };
}
