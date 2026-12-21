import std;
import error_report from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var b: u8[>..] = [];
    for i in 32 {
        b.clear();
        let n = i % 16;
        let ok = error_report::render_report(7, "abcdefghijklmno"[..n], if i < 16 { "file" } else { "" }, b);
        law(i, n > 0, ok, if n > 0 { ends_with(b, "}") } else { b.len == 0 });
    }
    b.clear();
    let sev_ok = error_report::render_report_with_severity("warn", 9, "slow", "db", b);
    law(32, true, sev_ok, starts_with(b, "{\"severity\":\"warn\"") && ends_with(b, "}"));
    b.clear();
    let txt_ok = error_report::render_text_report(9, "slow", "db", b);
    law(33, true, txt_ok, b == "[E9] db: slow");
}
