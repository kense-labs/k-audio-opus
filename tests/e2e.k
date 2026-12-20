import std;
import audio_opus from "..";

fn main() {
    let pkt: u8[3] = [12, 1, 2];
    let r = audio_opus::decode_voice(pkt[..]);
    assert(r.ok && r.channels == 2 && r.frame_count == 1 && r.samples_48k == 960);

    let short_p: u8[1] = [12];
    let e = audio_opus::decode_voice(short_p[..]);
    assert(!e.ok && e.rc == 1);
    assert(audio_opus::opus_diagnostic(e.rc) == "incomplete_opus_packet");
    assert(audio_opus::opus_diagnostic(0) == "ok");
    assert(audio_opus::opus_diagnostic(1) == "incomplete_opus_packet");
    assert(audio_opus::opus_diagnostic(2) == "unsupported_vbr_frame_code");
    assert(audio_opus::opus_diagnostic(99) == "unknown_error");
    let cov_vbr: u8[2] = [3, 0];
    let cov_e2 = audio_opus::decode_voice(cov_vbr[..]);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    let cov_p2: u8[2] = [16, 0];
    let cov_r2 = audio_opus::decode_voice(cov_p2[..]);
    assert(cov_r2.ok && cov_r2.samples_48k == 1920);
    let cov_p3: u8[2] = [24, 0];
    let cov_r3 = audio_opus::decode_voice(cov_p3[..]);
    assert(cov_r3.ok && cov_r3.samples_48k == 2880);
    print("E2E OK");
}
