import std;
import cache_tinylfu from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cf in 0..4 {
        for vf in 0..4 {
            for valid in 0..2 {
                var tf = cache_tinylfu::TinyLfu { .. };
                for a in 0..cf { cache_tinylfu::record_access(tf, 1); }
                for b in 0..vf { cache_tinylfu::record_access(tf, 2); }
                let ck = if valid == 1 { 1 } else { 0 };
                let exp = valid == 1;
                let r = cache_tinylfu::admit_key(tf, ck, 2);
                let post = if exp {
                    r.rc == 0 && r.admitted == (cf > vf) && r.cand_freq == cf && r.victim_freq == vf
                } else {
                    r.rc > 0 && !r.admitted
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
