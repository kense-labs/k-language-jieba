import std;
import language_jieba from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mws = [2, 3, 6, 24, 25];
    for mi in 0..5 {
        let mw = mws[mi];
        for ti in 0..3 {
            let txt = if ti == 0 { "" } else if ti == 1 { "科学" } else { "中国A" };
            let res = language_jieba::segment(txt, mw);
            let expected = mw >= 3 && mw <= 24;
            let post = if expected {
                res.rc == 0 && res.covered_bytes == txt.len && (ti != 1 || mw < 6 || (res.dict_hits == 1 && res.tokens == 1))
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
