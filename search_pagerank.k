namespace search_pagerank;

import std;
import .internal.search_pagerank_core;

struct RankResult {
    ok:       bool = false,
    rc:       i64  = 0,
    top_node: i64  = -1,
    top_rank: i64  = 0,
}

inline fn pagerank_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid node count or iteration limit";
}

inline fn rank_nodes(adj: const bool[:], n: i64, iters: i64) -> RankResult {
    if n <= 0 || n > 4 || iters <= 0 {
        return RankResult { ok: false, rc: 1, top_node: -1, top_rank: 0 };
    }
    var pr: i64[4] = [0; 4];
    for i in 0..n { pr[i] = 1000 / n; }
    for step in 0..iters {
        var nxt: i64[4] = [0; 4];
        let base = 200 / n;
        for i in 0..n { nxt[i] = base; }
        for u in 0..n {
            let deg = search_pagerank_core::out_degree(adj, u, n);
            if deg > 0 {
                let share = (pr[u] * 80) / (100 * deg);
                for v in 0..n {
                    if adj[u * 4 + v] { nxt[v] += share; }
                }
            } else {
                let share = (pr[u] * 80) / (100 * n);
                for v in 0..n { nxt[v] += share; }
            }
        }
        for i in 0..n { pr[i] = nxt[i]; }
    }
    var best: i64 = 0;
    for i in 1..n {
        if pr[(i) & 3] > pr[(best) & 3] { best = i; }
    }
    return RankResult { ok: true, rc: 0, top_node: best, top_rank: pr[(best) & 3] };
}
