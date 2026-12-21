namespace audio_opus;

import std;
import .internal.audio_opus_core;

struct OpusPacketInfo {
    ok:          bool = false,
    rc:          i64  = 0,
    channels:    i64  = 0,
    frame_count: i64  = 0,
    samples_48k: i64  = 0,
}

inline fn opus_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "incomplete_opus_packet"; }
    if rc == 2 { return "unsupported_vbr_frame_code"; }
    return "unknown_error";
}

inline fn decode_voice(packet: const u8[:]) -> OpusPacketInfo {
    if packet.len < 2 {
        return OpusPacketInfo { ok: false, rc: 1, .. };
    }
    let toc = packet[0] as i64;
    let cfg = toc / 8;
    let stereo = ((toc / 4) % 2) == 1;
    let code = toc % 4;
    if code == 3 {
        return OpusPacketInfo { ok: false, rc: 2, .. };
    }
    let fc = if code == 0 { 1 } else { 2 };
    let spf = audio_opus_core::toc_frame_samples(cfg);
    return OpusPacketInfo {
        ok:          true,
        rc:          0,
        channels:    if stereo { 2 } else { 1 },
        frame_count: fc,
        samples_48k: fc * spf,
    };
}
