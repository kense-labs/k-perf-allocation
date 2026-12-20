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
    var emp: i64[>..] = [];
    let e1 = perf_allocation::allocation_sites(emp[..], emp[..]);
    assert(!e1.ok && e1.rc == 1);
    let s2 = [10, 20];
    let b2 = [50, 300];
    let r2 = perf_allocation::allocation_sites(s2[..], b2[..]);
    assert(r2.ok && r2.top_site == 20 && r2.top_bytes == 300);
    print("E2E OK");
}
