import std;
import os_notify from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for up in 0..2 {
        for dnd in 0..2 {
            for has_t in 0..2 {
                for urg in 0..4 {
                    let t = if has_t == 1 { "Alert" } else { "" };
                    let exp = up == 1 && has_t == 1 && urg <= 2 && !(dnd == 1 && urg < 2);
                    let r = os_notify::post_notice(up == 1, dnd == 1, t, urg);
                    let post = if exp { r.rc == 0 && r.delivered_urgency == urg } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
