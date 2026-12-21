namespace inference_batch_core;

import std;

inline fn remaining_tokens(max_t: i64, used_t: i64) -> i64 {
    return max_t - used_t;
}
