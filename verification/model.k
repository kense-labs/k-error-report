import std;
import error_report from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 32 { var b: u8[>..] = []; let n = i % 16; let ok = error_report::render_report(7, "abcdefghijklmno"[..n], if i < 16 { "file" } else { "" }, b); law(i, n > 0, ok, if n > 0 { ends_with(b, "}") } else { b.len == 0 }); }
}
