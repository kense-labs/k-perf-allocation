import std;
import perf_allocation from "..";

fn main() {
    let s = [10, 20, 10];
    let b = [100, 150, 100];
    let r = perf_allocation::allocation_sites(s[..], b[..]);
    assert(r.ok && r.total_bytes == 350 && r.top_site == 10 && r.top_bytes == 200);

    let bad_b = [100, -1, 100];
    let br = perf_allocation::allocation_sites(s[..], bad_b[..]);
    assert(!br.ok && br.rc == 1);
    assert(perf_allocation::allocation_diagnostic(br.rc) == "empty allocation profile or invalid site/bytes");
    print("E2E OK");
}
