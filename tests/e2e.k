import std;
import os_notify from "..";

fn main() {
    let ok = os_notify::post_notice(true, true, "Disk Full", 2);
    assert(ok.ok && ok.delivered_urgency == 2);

    let sup = os_notify::post_notice(true, true, "New Mail", 1);
    assert(!sup.ok && sup.rc == 3);
    assert(os_notify::notify_diagnostic(sup.rc) == "suppressed by do-not-disturb mode");

    assert(!os_notify::post_notice(false, false, "Hi", 1).ok);
    let e2 = os_notify::post_notice(true, false, "", 1);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
