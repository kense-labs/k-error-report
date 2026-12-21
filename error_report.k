namespace error_report;

import std;
import json;

inline fn is_valid_report(message: const u8[:]) -> bool {
    return message.len > 0;
}
inline fn render_report(code: i64, message: const u8[:], source: const u8[:], out: u8[>..]&) -> bool {
    if message.len == 0 { return false; }
    format(out, "{\"code\":", code, ",\"message\":");
    json::format_string(out, message);
    out.append(",\"source\":");
    json::format_string(out, source);
    out.push('}');
    return true;
}
inline fn render_report_with_severity(severity: const u8[:], code: i64, message: const u8[:], source: const u8[:], out: u8[>..]&) -> bool {
    if severity.len == 0 || message.len == 0 { return false; }
    out.append("{\"severity\":");
    json::format_string(out, severity);
    format(out, ",\"code\":", code, ",\"message\":");
    json::format_string(out, message);
    out.append(",\"source\":");
    json::format_string(out, source);
    out.push('}');
    return true;
}
inline fn render_text_report(code: i64, message: const u8[:], source: const u8[:], out: u8[>..]&) -> bool {
    if message.len == 0 { return false; }
    if source.len > 0 {
        format(out, "[E", code, "] ", source, ": ", message);
    } else {
        format(out, "[E", code, "] ", message);
    }
    return true;
}
