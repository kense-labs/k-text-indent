namespace text_indent;
import std;
import .internal.text_utf8;
struct Line { start: i64, content: i64, end: i64, columns: i64, mixed: bool }
inline fn indent_diagnostic(rc: i64) -> const u8[:] { if rc == -1 { return "ok"; } if rc == -2 { return "invalid tab width"; } return "invalid UTF-8"; }
// Each line has a half-open content span excluding CR/LF. A final newline opens an empty line.
inline fn count_indent(src: const u8[:], tab: i64, lines: Line[>..]&) -> i64 {
    if tab < 1 || tab > 256 { return -2; }
    var d = text_utf8::Decoder { .. };
    if !text_utf8::feed(d, src) || !text_utf8::finish(d) { return text_utf8::offset(d); }
    var pos = 0;
    while pos <= src.len {
        let start = pos; var col = 0; var spaces = false; var tabs = false;
        while pos < src.len {
            let c = src[pos];
            if c == 32 { spaces = true; col += 1; }
            else if c == 9 { tabs = true; col += tab - col % tab; }
            else { break; } pos += 1;
        }
        let content = pos;
        while pos < src.len && src[pos] != 10 && src[pos] != 13 { pos += 1; }
        lines.push(Line { start: start, content: content, end: pos, columns: col, mixed: spaces && tabs });
        if pos == src.len { break; }
        if src[pos] == 13 && pos + 1 < src.len && src[pos + 1] == 10 { pos += 1; } pos += 1;
    }
    return -1;
}
