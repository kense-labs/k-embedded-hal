namespace embedded_hal;

import std;
import .internal.embedded_hal_core;

struct PinSpec {
    ok:     bool = false,
    rc:     i64  = 0,
    port:   i64  = 0,
    pin:    i64  = 0,
    mode:   i64  = 0, // 0=input, 1=output, 2=alt_fn, 3=analog
    alt_fn: i64  = 0,
}

inline fn hal_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid MCU port, pin index, or mode"; }
    return "alternate function index out of AF0..AF15 range";
}

inline fn describe_pin(port: i64, pin: i64, mode: i64, alt_fn: i64) -> PinSpec {
    if !embedded_hal_core::port_pin_ok(port, pin) || (mode as! u64) > 3 {
        return PinSpec { ok: false, rc: 1, .. };
    }
    if mode == 2 && (alt_fn < 0 || alt_fn > 15) {
        return PinSpec { ok: false, rc: 2, .. };
    }
    let af = if mode == 2 { alt_fn } else { 0 };
    return PinSpec { ok: true, rc: 0, port: port, pin: pin, mode: mode, alt_fn: af };
}
