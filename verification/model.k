import std;
import embedded_hal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let afs = [-1, 0, 15, 16];
    for pin in 0..2 {
        let pno = if pin == 0 { 0 } else { 16 };
        for mode in 0..4 {
            for ai in 0..4 {
                let af = afs[ai];
                let exp = pno <= 15 && !(mode == 2 && (af < 0 || af > 15));
                let r = embedded_hal::describe_pin(0, pno, mode, af);
                let post = if exp { r.rc == 0 && r.alt_fn == (if mode == 2 { af } else { 0 }) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
