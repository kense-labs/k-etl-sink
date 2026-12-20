import std;
import etl_sink from "..";

fn main() {
    var s = etl_sink::SinkState { .. };
    let r1 = etl_sink::write_batch(s, 1, 10);
    let r2 = etl_sink::write_batch(s, 2, 15);
    assert(r1.ok && r2.ok && s.checkpoint == 2 && s.total_rows == 25);
    let dup = etl_sink::write_batch(s, 2, 15);
    assert(dup.ok && dup.replayed && dup.written == 0 && s.total_rows == 25);

    let gap = etl_sink::write_batch(s, 4, 5);
    assert(!gap.ok && gap.rc == 2 && s.checkpoint == 2 && s.total_rows == 25);
    assert(etl_sink::sink_diagnostic(gap.rc) == "batch sequence gap preserves last checkpoint");
    print("E2E OK");
}
