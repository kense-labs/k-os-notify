namespace os_notify_core;

import std;

// urgency: 0=low, 1=normal, 2=critical
fn valid_urgency(u: i64) -> bool {
    return u >= 0 && u <= 2;
}
