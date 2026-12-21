import std;
import error_report from "..";

fn main() {
    var b: u8[>..] = [];
    assert(error_report::is_valid_report("ok") && !error_report::is_valid_report(""));
    assert(error_report::render_report(7, "a\nb", "lib", b));
    assert(b == "{\"code\":7,\"message\":\"a\\nb\",\"source\":\"lib\"}");
    b.clear();
    assert(error_report::render_report_with_severity("error", 7, "bad", "io", b));
    assert(b == "{\"severity\":\"error\",\"code\":7,\"message\":\"bad\",\"source\":\"io\"}");
    assert(!error_report::render_report_with_severity("", 7, "bad", "io", b));
    b.clear();
    assert(error_report::render_text_report(7, "boom", "net", b) && b == "[E7] net: boom");
    b.clear();
    assert(error_report::render_text_report(7, "boom", "", b) && b == "[E7] boom");
    print("E2E OK");
}
