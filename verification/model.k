import std;
import audio_opus from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for code in 0..4 {
        for plen in 1..3 {
            var buf: u8[>..] = [];
            buf.push((8 + code) as u8);
            if plen == 2 { buf.push(0); }
            let res = audio_opus::decode_voice(buf[..]);
            let exp = (plen >= 2) && (code != 3);
            let post = if exp {
                res.rc == 0 && res.samples_48k == (if code == 0 { 960 } else { 1920 })
            } else {
                res.rc > 0 && res.samples_48k == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
