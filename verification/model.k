import std;
import nn_optim from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let betas = [-0.1, 0.0, 0.9, 1.0];
    let lrs = [0.0, 0.1];
    let w = [2.0, 2.0];
    let g = [1.0, 1.0];
    let v = [0.0, 0.0];
    for bi in 0..4 {
        let beta = betas[bi];
        for li in 0..2 {
            let lr = lrs[li];
            let res = nn_optim::update_weights(w[..], g[..], v[..], lr, beta, 0.01);
            let expected = lr > 0.0 && beta >= 0.0 && beta < 1.0;
            let post = if expected {
                res.rc == 0 && res.weights[0] < 2.0
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
