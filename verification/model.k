import std;
import text_indent from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let widths = [0, 1, 2, 3, 4, 8, 256, 257]; let tail = ["x", "汉", "é", "\xff", "\xed\xa0"];
    var k = 0; for width in widths { for p in 10 { for j in tail.len {
        let s = str("         "[0..p], "\t ", tail[j]); var lines: text_indent::Line[>..] = [];
        let rc = text_indent::count_indent(s, width, lines);
        let valid = width != 0 && width != 257; let want = valid && j < 3;
        var ok = !want && lines.len == 0 && rc == (if valid { p + 2 } else { -2 });
        if want && lines.len == 1 {
            var stop = width; while stop <= p { stop += width; }
            let x = lines[0]; ok = x.start == 0 && x.mixed && x.columns == stop + 1 && x.content == p + 2 && x.end == s.len;
        }
        law(k, want, rc == -1, ok); k += 1;
    } } }
}
