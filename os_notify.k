namespace os_notify;

import std;
import .internal.os_notify_core;

struct NotifyReply {
    ok:                bool = false,
    rc:                i64  = 0,
    delivered_urgency: i64  = 0,
}

inline fn notify_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "desktop notification service unavailable"; }
    if rc == 2 { return "empty title or invalid urgency level"; }
    return "suppressed by do-not-disturb mode";
}

inline fn post_notice(daemon_up: bool, dnd: bool, title: const u8[:], urgency: i64) -> NotifyReply {
    if !daemon_up {
        return NotifyReply { ok: false, rc: 1, .. };
    }
    if title.len == 0 || !os_notify_core::valid_urgency(urgency) {
        return NotifyReply { ok: false, rc: 2, .. };
    }
    if dnd && urgency < 2 {
        return NotifyReply { ok: false, rc: 3, .. };
    }
    return NotifyReply { ok: true, rc: 0, delivered_urgency: urgency };
}
