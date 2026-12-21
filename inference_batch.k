namespace inference_batch;

import std;
import .internal.inference_batch_core;

struct BatchQueue {
    max_reqs:      i64 = 4,
    max_tokens:    i64 = 128,
    active_reqs:   i64 = 0,
    active_tokens: i64 = 0,
}

struct EnqueueResult {
    ok:               bool = false,
    rc:               i64  = 0,
    slot:             i64  = -1,
    remaining_budget: i64  = 0,
}

inline fn batch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid request token count or queue config"; }
    return "batch slot or token budget exhausted";
}

inline fn enqueue(q: BatchQueue&, req_tokens: i64) -> EnqueueResult {
    if req_tokens < 1 || q.max_reqs < 1 || q.max_tokens < 1 {
        return EnqueueResult { ok: false, rc: 1, .. };
    }
    if q.active_reqs >= q.max_reqs || q.active_tokens + req_tokens > q.max_tokens {
        return EnqueueResult { ok: false, rc: 2, remaining_budget: inference_batch_core::remaining_tokens(q.max_tokens, q.active_tokens), .. };
    }
    let slot = q.active_reqs;
    q.active_reqs += 1;
    q.active_tokens += req_tokens;
    return EnqueueResult {
        ok:               true,
        rc:               0,
        slot:             slot,
        remaining_budget: inference_batch_core::remaining_tokens(q.max_tokens, q.active_tokens),
    };
}
