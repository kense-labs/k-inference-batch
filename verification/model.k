import std;
import inference_batch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for used_r in 0..3 {
        for used_t in 0..4 {
            for req_t in 1..4 {
                var q = inference_batch::BatchQueue { max_reqs: 2, max_tokens: 5, active_reqs: used_r, active_tokens: used_t };
                let res = inference_batch::enqueue(q, req_t);
                let expected = used_r < 2 && (used_t + req_t) <= 5;
                let post = if expected {
                    res.rc == 0 && q.active_reqs == used_r + 1 && q.active_tokens == used_t + req_t
                } else {
                    res.rc == 2 && q.active_reqs == used_r && q.active_tokens == used_t
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
