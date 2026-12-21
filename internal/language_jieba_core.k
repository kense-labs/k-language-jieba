namespace language_jieba_core;

import std;

inline fn match_at(s: const u8[:], pos: i64, pat: const u8[:]) -> bool {
    if pos + pat.len > s.len { return false; }
    for i in 0..pat.len { let k = pos + i; if k < 0 || k >= s.len || s[k] != pat[i] { return false; } }
    return true;
}

inline fn utf8_step(b: u8) -> i64 {
    if b < 128 { return 1; }
    if b < 224 { return 2; }
    if b < 240 { return 3; }
    return 4;
}
