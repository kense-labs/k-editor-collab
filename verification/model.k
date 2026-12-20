import std;
import editor_collab from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lp_i in 0..3 {
        for rp_i in 0..3 {
            for ls in 1..3 {
                for rs in 1..3 {
                    let lp = if lp_i == 0 { -1 } else if lp_i == 1 { 5 } else { 10 };
                    let rp = if rp_i == 0 { 2 } else if rp_i == 1 { 5 } else { 12 };
                    let exp = lp >= 0 && ls != rs;
                    let r = editor_collab::merge_changes(lp, ls, rp, 4, rs);
                    let sh = rp < lp || (rp == lp && rs < ls);
                    let post = if exp {
                        r.rc == 0 && r.shifted == sh && r.transformed_pos == (if sh { lp + 4 } else { lp })
                    } else {
                        r.rc > 0 && !r.shifted
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
