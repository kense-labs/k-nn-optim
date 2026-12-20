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
    print("E2E OK");
}
