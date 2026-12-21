namespace cache_tinylfu_core;

import std;

inline fn cms_h1(k: i64) -> i64 {
    return (k * 7 + 3) % 16;
}

inline fn cms_h2(k: i64) -> i64 {
    return (k * 13 + 5) % 16;
}
