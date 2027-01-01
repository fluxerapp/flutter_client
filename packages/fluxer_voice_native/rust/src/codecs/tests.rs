// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoRtpCodec;

use super::vpx::Planes;
use super::{SoftwareDecoder, Vp8Encoder};

const WIDTH: usize = 320;
const HEIGHT: usize = 180;

struct Grey {
    y: Vec<u8>,
    uv: Vec<u8>,
}

fn grey(luma: u8) -> Grey {
    Grey {
        y: vec![luma; WIDTH * HEIGHT],
        uv: [90, 160].repeat(WIDTH * HEIGHT / 4),
    }
}

impl Grey {
    fn planes(&self) -> Planes<'_> {
        Planes::Nv12 {
            y: (&self.y, WIDTH),
            uv: (&self.uv, WIDTH),
        }
    }
}

fn encoder() -> Vp8Encoder {
    Vp8Encoder::open(WIDTH as u32, HEIGHT as u32, 30, 400_000, false).expect("an encoder")
}

#[test]
fn vp8_survives_an_encoder_and_a_decoder() {
    let mut encoder = encoder();
    let mut decoder = SoftwareDecoder::open(VideoRtpCodec::Vp8).expect("a decoder");
    let mut layers = Vec::new();
    for index in 0..6_u64 {
        let frame = grey(100 + index as u8);
        let unit = encoder
            .encode(frame.planes(), index * 33_333, index == 4)
            .expect("a frame")
            .expect("an output");
        assert_eq!(unit.keyframe, index == 0 || index == 4);
        layers.push(unit.temporal_id);
        let data = unit.data.to_vec();
        let picture = decoder
            .decode(&data)
            .ok()
            .flatten()
            .expect("a decoded picture");
        assert_eq!((picture.width, picture.height), (320, 180));
        for (plane, expected) in [100 + index as u8, 90, 160].into_iter().enumerate() {
            let (pixels, stride) = picture.plane(plane);
            let (row, column) = if plane == 0 { (90, 160) } else { (45, 80) };
            assert!(pixels[stride * row + column].abs_diff(expected) < 10);
        }
    }
    assert_eq!(layers, vec![0, 1, 0, 1, 0, 1]);
}

#[cfg(target_os = "macos")]
#[test]
fn a_decoded_picture_is_copied_as_nv12() {
    let mut encoder = encoder();
    let frame = grey(100);
    let unit = encoder
        .encode(frame.planes(), 0, true)
        .expect("a frame")
        .expect("an output");
    let mut decoder = SoftwareDecoder::open(VideoRtpCodec::Vp8).expect("a decoder");
    let picture = decoder.decode(unit.data).ok().flatten().expect("a picture");
    let mut luma = vec![0_u8; WIDTH * HEIGHT];
    let mut chroma = vec![0_u8; WIDTH * HEIGHT / 2];
    picture.write_nv12(&mut luma, WIDTH, &mut chroma, WIDTH);
    assert!(luma[WIDTH * 90 + 160].abs_diff(100) < 10);
    assert!(chroma[WIDTH * 45 + 160].abs_diff(90) < 10);
    assert!(chroma[WIDTH * 45 + 161].abs_diff(160) < 10);
}

#[test]
fn a_small_plane_is_refused() {
    let mut encoder = encoder();
    let frame = grey(1);
    let short = Planes::Nv12 {
        y: (&frame.y[..WIDTH * 10], WIDTH),
        uv: (&frame.uv, WIDTH),
    };
    assert!(encoder.encode(short, 0, true).is_err());
}

#[test]
fn broken_video_is_an_error_and_not_a_crash() {
    for codec in [VideoRtpCodec::Vp8, VideoRtpCodec::Vp9, VideoRtpCodec::Av1] {
        let mut decoder = SoftwareDecoder::open(codec).expect("a decoder");
        assert!(decoder.decode(&[]).is_err());
        for length in [1, 7, 90, 4_000] {
            let noise: Vec<u8> = (0..length).map(|byte| (byte * 37 % 251) as u8).collect();
            assert!(!matches!(decoder.decode(&noise), Ok(Some(_))));
        }
    }
    assert!(SoftwareDecoder::open(VideoRtpCodec::H265).is_none());
}
