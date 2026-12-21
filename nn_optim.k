namespace nn_optim;

import std;
import .internal.nn_optim_core;

struct OptimStep {
    ok:       bool    = false,
    rc:       i64     = 0,
    n:        i64     = 0,
    weights:  f64[16] = [0.0; 16],
    velocity: f64[16] = [0.0; 16],
}

inline fn optim_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid tensor length (1..16) or mismatch"; }
    return "invalid lr, momentum beta [0,1), or weight decay";
}

inline fn update_weights(w: const f64[:], g: const f64[:], v: const f64[:], lr: f64, beta: f64, decay: f64) -> OptimStep {
    let n = w.len;
    if n < 1 || n > 16 || g.len != n || v.len != n {
        return OptimStep { ok: false, rc: 1, .. };
    }
    if lr <= 0.0 || beta < 0.0 || beta >= 1.0 || decay < 0.0 {
        return OptimStep { ok: false, rc: 2, .. };
    }
    var out = OptimStep { ok: true, rc: 0, n: n, .. };
    for i in 0..n {
        var nw = 0.0;
        var nv = 0.0;
        nn_optim_core::momentum_step(w[i], g[i], v[i], lr, beta, decay, nw, nv);
        out.weights[i] = nw;
        out.velocity[i] = nv;
    }
    return out;
}
