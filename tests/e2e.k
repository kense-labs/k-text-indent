import std;
import text_indent from "..";
fn main() {
    let s = "  \t汉字\r\n\t é\r  \n"; var lines: text_indent::Line[>..] = [];
    assert(text_indent::count_indent(s, 4, lines) == -1 && lines.len == 4);
    assert(lines[0].columns == 4 && lines[0].mixed && s[lines[0].content..lines[0].end] == "汉字");
    assert(lines[1].start == 11 && lines[1].columns == 5 && s[lines[1].content..lines[1].end] == "é");
    assert(lines[2].columns == 2 && lines[2].content == lines[2].end && lines[3].start == s.len);
    assert(text_indent::count_indent("a\n \xe4\xb8", 4, lines) == 3 && lines.len == 4);
    assert(text_indent::indent_diagnostic(text_indent::count_indent("", 257, lines)) == "invalid tab width");
    var b: text_indent::Line[>..] = []; assert(text_indent::count_indent(s, 4, b) == -1 && b.len == 4 && b[1].content == lines[1].content);
    assert(text_indent::count_indent("", 4, b) == -1 && b[4].columns == 0 && b[4].end == 0);
    var l4: text_indent::Line[>..] = []; assert(text_indent::count_indent("  😀\n", 4, l4) == -1 && l4[0].columns == 2);
    print("E2E OK");
}
