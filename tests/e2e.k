import std;
import error_report from "..";

fn main() {
    var b: u8[>..] = []; assert(error_report::render_report(7, "a\nb", "lib", b)); assert(b == "{\"code\":7,\"message\":\"a\\nb\",\"source\":\"lib\"}");
    print("E2E OK");
}
