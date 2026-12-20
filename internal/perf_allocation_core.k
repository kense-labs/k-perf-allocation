namespace perf_allocation_core;

import std;

fn locate_site(sites: const i64[:], n: i64, sid: i64) -> i64 {
    for i in 0..n {
        if sites[i] == sid { return i; }
    }
    return -1;
}
