namespace perf_allocation;

import std;
import .internal.perf_allocation_core;

struct HotspotReport {
    ok:          bool = false,
    rc:          i64  = 0,
    total_bytes: i64  = 0,
    top_site:    i64  = 0,
    top_bytes:   i64  = 0,
}

inline fn allocation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty allocation profile or invalid site/bytes";
}

inline fn allocation_sites(sites: const i64[:], bytes: const i64[:]) -> HotspotReport {
    if sites.len == 0 || sites.len != bytes.len || sites.len > 16 {
        return HotspotReport { ok: false, rc: 1, .. };
    }
    var site_id: i64[16] = [0; 16];
    var site_b:  i64[16] = [0; 16];
    var n:       i64     = 0;
    var tot:     i64     = 0;
    for i in 0..sites.len {
        let sid = sites[i];
        let b = bytes[i];
        if sid <= 0 || b <= 0 {
            return HotspotReport { ok: false, rc: 1, .. };
        }
        let raw = perf_allocation_core::locate_site(site_id[..], n, sid);
        let found = if raw >= 0 && raw < 16 { raw } else { -1 };
        if found >= 0 { site_b[found] += b; }
        else {
            site_id[n & 15] = sid;
            site_b[n & 15] = b;
            n += 1;
        }
        tot += b;
    }
    var best_s: i64 = site_id[0];
    var best_b: i64 = site_b[0];
    for i in 1..n {
        let ii = i & 15;
        if site_b[ii] > best_b {
            best_b = site_b[ii];
            best_s = site_id[ii];
        }
    }
    return HotspotReport { ok: true, rc: 0, total_bytes: tot, top_site: best_s, top_bytes: best_b };
}
