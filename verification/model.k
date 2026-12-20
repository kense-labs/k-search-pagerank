import std;
import search_pagerank from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 0..6 {
        for iters in 0..3 {
            for sink in 0..2 {
                var adj: bool[16] = [false; 16];
                if n >= 2 {
                    let target = if sink == 0 { 0 } else { 1 };
                    for u in 0..n {
                        if u != target && u < 4 { adj[u * 4 + target] = true; }
                    }
                }
                let exp = n >= 1 && n <= 4 && iters > 0;
                let wtop = if n == 1 { 0 } else if sink == 0 { 0 } else { 1 };
                let r = search_pagerank::rank_nodes(adj[..], n, iters);
                let post = if exp {
                    r.rc == 0 && r.top_node == wtop && r.top_rank > 0
                } else {
                    r.rc > 0 && r.top_node == -1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
