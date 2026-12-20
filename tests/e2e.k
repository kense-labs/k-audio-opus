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
    print("E2E OK");
}
