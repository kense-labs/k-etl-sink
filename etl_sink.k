namespace etl_sink;

import std;
import .internal.etl_sink_core;

struct SinkState {
    checkpoint: i64 = 0,
    total_rows: i64 = 0,
}

struct WriteReport {
    ok:         bool = false,
    rc:         i64  = 0,
    replayed:   bool = false,
    checkpoint: i64  = 0,
    written:    i64  = 0,
}

inline fn sink_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid batch id or row count"; }
    return "batch sequence gap preserves last checkpoint";
}

inline fn write_batch(s: SinkState&, batch_id: i64, rows: i64) -> WriteReport {
    if batch_id <= 0 || rows <= 0 {
        return WriteReport { ok: false, rc: 1, replayed: false, checkpoint: s.checkpoint, written: 0 };
    }
    if batch_id <= s.checkpoint {
        return WriteReport { ok: true, rc: 0, replayed: true, checkpoint: s.checkpoint, written: 0 };
    }
    if !etl_sink_core::is_next_batch(s.checkpoint, batch_id) {
        return WriteReport { ok: false, rc: 2, replayed: false, checkpoint: s.checkpoint, written: 0 };
    }
    s.checkpoint = batch_id;
    s.total_rows += rows;
    return WriteReport { ok: true, rc: 0, replayed: false, checkpoint: s.checkpoint, written: rows };
}
