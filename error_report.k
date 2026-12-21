namespace error_report;

import std;
import json;

inline fn render_report(code: i64, message: const u8[:], source: const u8[:], out: u8[>..]&) -> bool {
    if message.len == 0 { return false; } format(out, "{\"code\":", code, ",\"message\":"); json::format_string(out, message); out.append(",\"source\":"); json::format_string(out, source); out.push('}'); return true;
}
