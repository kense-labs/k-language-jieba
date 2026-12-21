namespace language_jieba;

import std;
import .internal.language_jieba_core;

struct SegResult {
    ok:            bool = false,
    rc:            i64  = 0,
    tokens:        i64  = 0,
    dict_hits:     i64  = 0,
    covered_bytes: i64  = 0,
}

inline fn jieba_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "max_word_bytes must be in 3..24";
}

inline fn segment(text: const u8[:], max_word_bytes: i64) -> SegResult {
    if max_word_bytes < 3 || max_word_bytes > 24 {
        return SegResult { ok: false, rc: 1, .. };
    }
    var i:    i64 = 0;
    var toks: i64 = 0;
    var hits: i64 = 0;
    while i >= 0 && i < text.len {
        var step: i64 = 0;
        if max_word_bytes >= 6 && language_jieba_core::match_at(text, i, "中国") { step = 6; hits += 1; }
        else if max_word_bytes >= 6 && language_jieba_core::match_at(text, i, "科学") { step = 6; hits += 1; }
        else if max_word_bytes >= 6 && language_jieba_core::match_at(text, i, "计算") { step = 6; hits += 1; }
        else {
            step = language_jieba_core::utf8_step(text[i]);
            if i + step > text.len { step = 1; }
        }
        i += step;
        toks += 1;
    }
    return SegResult { ok: true, rc: 0, tokens: toks, dict_hits: hits, covered_bytes: i };
}
