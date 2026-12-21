namespace audio_opus_core;

import std;

inline fn toc_frame_samples(cfg: i64) -> i64 {
    let m = cfg % 4;
    if m == 0 { return 480; }
    if m == 1 { return 960; }
    if m == 2 { return 1920; }
    return 2880;
}
