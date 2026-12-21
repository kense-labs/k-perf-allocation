namespace perf_allocation_core;

import std;

inline fn locate_site(sites: const i64[:], n: i64, sid: i64) -> i64 {
    let lim = if n < sites.len { n } else { sites.len };
    for i in 0..lim {
        if sites[i] == sid { return i; }
    }
    return -1;
}
