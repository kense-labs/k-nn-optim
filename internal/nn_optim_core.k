namespace nn_optim_core;

import std;

inline fn momentum_step(w: f64, g: f64, v: f64, lr: f64, beta: f64, decay: f64, out_w: f64&, out_v: f64&) {
    let nv = beta * v + g;
    out_v = nv;
    out_w = w * (1.0 - lr * decay) - lr * nv;
}
