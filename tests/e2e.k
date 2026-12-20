import std;
import math;
import nn_optim from "..";

fn main() {
    let w = [1.0, 2.0];
    let g = [0.5, -0.5];
    let v = [0.0, 0.0];
    let r = nn_optim::update_weights(w[..], g[..], v[..], 0.1, 0.9, 0.0);
    assert(r.ok && abs(r.weights[0] - 0.95) < 1.0e-12 && abs(r.weights[1] - 2.05) < 1.0e-12);

    let bad = nn_optim::update_weights(w[..], g[..], v[..], 0.1, 1.0, 0.0);
    assert(!bad.ok && bad.rc == 2);
    assert(nn_optim::optim_diagnostic(bad.rc) == "invalid lr, momentum beta [0,1), or weight decay");

    let g1 = [0.5];
    let b1 = nn_optim::update_weights(w[..], g1[..], v[..], 0.1, 0.9, 0.0);
    assert(!b1.ok && b1.rc == 1);
    assert(nn_optim::optim_diagnostic(0) == "ok");
    assert(nn_optim::optim_diagnostic(1) == "invalid tensor length (1..16) or mismatch");
    print("E2E OK");
}
