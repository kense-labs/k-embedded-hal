namespace embedded_hal_core;

import std;

inline fn port_pin_ok(port: i64, pin: i64) -> bool {
    return ((port as! u64) <= 3) && ((pin as! u64) <= 15);
}
