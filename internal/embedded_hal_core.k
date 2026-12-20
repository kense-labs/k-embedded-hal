namespace embedded_hal_core;

import std;

fn port_pin_ok(port: i64, pin: i64) -> bool {
    return port >= 0 && port <= 3 && pin >= 0 && pin <= 15;
}
