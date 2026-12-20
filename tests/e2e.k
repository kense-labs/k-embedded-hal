import std;
import embedded_hal from "..";

fn main() {
    let p = embedded_hal::describe_pin(1, 5, 2, 7);
    assert(p.ok && p.port == 1 && p.pin == 5 && p.alt_fn == 7);

    let bad_af = embedded_hal::describe_pin(1, 5, 2, 16);
    assert(!bad_af.ok && bad_af.rc == 2);
    assert(embedded_hal::hal_diagnostic(bad_af.rc) == "alternate function index out of AF0..AF15 range");
    let e1 = embedded_hal::describe_pin(-1, 0, 0, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
