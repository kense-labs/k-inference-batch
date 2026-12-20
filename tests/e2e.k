import std;
import inference_batch from "..";

fn main() {
    var q = inference_batch::BatchQueue { max_reqs: 2, max_tokens: 10, active_reqs: 0, active_tokens: 0 };
    let r1 = inference_batch::enqueue(q, 6);
    let r2 = inference_batch::enqueue(q, 4);
    let r3 = inference_batch::enqueue(q, 1);
    assert(r1.ok && r1.slot == 0 && r2.ok && r2.slot == 1 && r2.remaining_budget == 0 && !r3.ok && r3.rc == 2);
    assert(inference_batch::batch_diagnostic(r3.rc) == "batch slot or token budget exhausted");

    let b1 = inference_batch::enqueue(q, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(inference_batch::batch_diagnostic(0) == "ok");
    assert(inference_batch::batch_diagnostic(1) == "invalid request token count or queue config");
    print("E2E OK");
}
