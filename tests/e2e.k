import std;
import cache_tinylfu from "..";

fn main() {
    var tf = cache_tinylfu::TinyLfu { .. };
    assert(cache_tinylfu::record_access(tf, 1));
    assert(cache_tinylfu::record_access(tf, 1));
    assert(cache_tinylfu::record_access(tf, 2));

    let r1 = cache_tinylfu::admit_key(tf, 1, 2);
    assert(r1.ok && r1.admitted && r1.cand_freq == 2 && r1.victim_freq == 1);
    let r2 = cache_tinylfu::admit_key(tf, 2, 1);
    assert(r2.ok && !r2.admitted);

    let bad = cache_tinylfu::admit_key(tf, 0, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_tinylfu::tinylfu_diagnostic(bad.rc) == "invalid candidate or victim key");
    print("E2E OK");
}
