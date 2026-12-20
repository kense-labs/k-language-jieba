import std;
import language_jieba from "..";

fn main() {
    let r = language_jieba::segment("科学计算K", 12);
    assert(r.ok && r.dict_hits == 2 && r.tokens == 3 && r.covered_bytes == 13);

    let bad = language_jieba::segment("科学", 2);
    assert(!bad.ok && bad.rc == 1);
    assert(language_jieba::jieba_diagnostic(bad.rc) == "max_word_bytes must be in 3..24");

    let ru = language_jieba::segment("é世😀", 12);
    assert(ru.ok && ru.tokens == 3 && ru.covered_bytes == 9);
    assert(language_jieba::jieba_diagnostic(0) == "ok");
    print("E2E OK");
}
