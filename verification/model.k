import std;
import perf_allocation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s2 in 1..3 {
        for b0 in 0..3 {
            for b2 in 1..3 {
                let ss = [1, 2, s2];
                let bs = [b0 * 10, 15, b2 * 10];
                let exp = b0 > 0;
                let sum1 = if s2 == 1 { (b0 + b2) * 10 } else { b0 * 10 };
                let sum2 = if s2 == 2 { 15 + b2 * 10 } else { 15 };
                let wb = max(sum1, sum2);
                let r = perf_allocation::allocation_sites(ss[..], bs[..]);
                let post = if exp { r.rc == 0 && r.top_bytes == wb && r.total_bytes == b0 * 10 + 15 + b2 * 10 } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
