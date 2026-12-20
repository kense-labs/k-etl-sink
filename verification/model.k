import std;
import etl_sink from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ckpt in 0..3 {
        for bid in 0..5 {
            for rows in 0..2 {
                var s = etl_sink::SinkState { checkpoint: ckpt, total_rows: ckpt * 10 };
                let exp = bid > 0 && rows > 0 && bid <= (ckpt + 1);
                let replay = exp && bid <= ckpt;
                let r = etl_sink::write_batch(s, bid, rows * 5);
                let post = if exp {
                    r.rc == 0 && r.replayed == replay &&
                    s.checkpoint == (if replay { ckpt } else { bid }) &&
                    s.total_rows == (ckpt * 10 + (if replay { 0 } else { rows * 5 }))
                } else {
                    r.rc > 0 && s.checkpoint == ckpt && s.total_rows == (ckpt * 10)
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
