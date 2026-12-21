namespace search_pagerank_core;

import std;

inline fn out_degree(adj: const bool[:], u: i64, n: i64) -> i64 {
    var d: i64 = 0;
    for v in 0..n { if adj[u * 4 + v] { d += 1; } }
    return d;
}
