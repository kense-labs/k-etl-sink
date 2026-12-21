namespace etl_sink_core;

import std;

inline fn is_next_batch(ckpt: i64, batch_id: i64) -> bool {
    return batch_id == ckpt + 1;
}
