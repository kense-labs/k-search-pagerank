import std;
import search_pagerank from "..";

fn main() {
    // 0 -> 2, 1 -> 2, 2 -> 0: node 2 receives both links so ranks highest
    var adj: bool[16] = [false; 16];
    adj[0 * 4 + 2] = true;
    adj[1 * 4 + 2] = true;
    adj[2 * 4 + 0] = true;
    let r = search_pagerank::rank_nodes(adj[..], 3, 5);
    assert(r.ok && r.top_node == 2 && r.top_rank > 300);

    let bad = search_pagerank::rank_nodes(adj[..], 0, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(search_pagerank::pagerank_diagnostic(bad.rc) == "invalid node count or iteration limit");
    // edge coverage
    var sink_adj: bool[16] = [false; 16];
    sink_adj[0 * 4 + 1] = true;
    let r_sink = search_pagerank::rank_nodes(sink_adj[..], 2, 3);
    assert(r_sink.ok && r_sink.top_node == 1);
    print("E2E OK");
}
