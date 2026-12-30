// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoRtpCodec;
use windows::Win32::Foundation::HANDLE;
use windows::Win32::Graphics::Direct3D11::{
    D3D11_CPU_ACCESS_READ, D3D11_MAP_READ, D3D11_MAPPED_SUBRESOURCE, D3D11_TEXTURE2D_DESC,
    D3D11_USAGE_STAGING, ID3D11Texture2D,
};
use windows::Win32::Media::MediaFoundation::{MFT_ENUM_FLAG_ASYNCMFT, MFT_ENUM_FLAG_SYNCMFT};
use windows::core::Result;

use super::super::colour::Colour;
use super::super::encoder::{Frame, Shape};
use super::encoder::HardwareEncoder;
use super::foundation::Apartment;
use super::gpu::{Adapter, Gpu};
use super::painter::{Painter, Screen};
use openh264::formats::YUVSource;

const RED_BT709_HIGH: &[u8] = include_bytes!("../fixtures/red_bt709_high.h264");

fn pixel_seen_by_another_device(screen: &Screen) -> Result<[u8; 4]> {
    let (handle, width, height) = screen
        .front(|texture| (texture.handle(), texture.width, texture.height))
        .expect("a texture");
    let reader = Gpu::open(&Adapter::default())?;
    unsafe {
        let mut shared: Option<ID3D11Texture2D> = None;
        reader
            .device
            .OpenSharedResource(HANDLE(handle), &raw mut shared)?;
        let shared = shared.expect("the shared texture");
        let mut description = D3D11_TEXTURE2D_DESC::default();
        shared.GetDesc(&raw mut description);
        assert_eq!((description.Width, description.Height), (width, height));
        description.Usage = D3D11_USAGE_STAGING;
        description.BindFlags = 0;
        description.MiscFlags = 0;
        description.CPUAccessFlags = D3D11_CPU_ACCESS_READ.0 as u32;
        let mut copy = None;
        reader
            .device
            .CreateTexture2D(&raw const description, None, Some(&raw mut copy))?;
        let copy: ID3D11Texture2D = copy.expect("a readable copy");
        reader.context().CopyResource(&copy, &shared);
        let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
        reader
            .context()
            .Map(&copy, 0, D3D11_MAP_READ, 0, Some(&raw mut mapped))?;
        let row = (height / 2) as usize * mapped.RowPitch as usize;
        let pixel = mapped
            .pData
            .cast::<u8>()
            .add(row + width as usize / 2 * 4)
            .cast::<[u8; 4]>()
            .read();
        reader.context().Unmap(&copy, 0);
        Ok(pixel)
    }
}

#[test]
fn uploaded_pictures_reach_another_device() {
    let _apartment = Apartment::enter();
    let Some(screen) = Screen::open(Adapter::default()) else {
        eprintln!("skipped: no Direct3D 11 video device");
        return;
    };
    let mut painter = Painter::new(std::sync::Arc::clone(&screen));
    for (index, blue) in [10_u8, 90, 170, 250, 30].into_iter().enumerate() {
        let pixels = [blue, 20, 200, 255].repeat(64 * 32);
        painter.upload(&pixels, 64, 32).expect("an upload");
        let pixel = pixel_seen_by_another_device(&screen).expect("a readable texture");
        assert_eq!(pixel, [blue, 20, 200, 255], "picture {index}");
    }
}

#[test]
fn decoded_video_becomes_a_shared_texture() {
    let _apartment = Apartment::enter();
    let Some(screen) = Screen::open(Adapter::default()) else {
        eprintln!("skipped: no Direct3D 11 video device");
        return;
    };
    let mut painter = Painter::with_any_decoder(std::sync::Arc::clone(&screen));
    let colour = Colour::of(RED_BT709_HIGH).expect("a colour description");
    let size = (0..30).find_map(|_| {
        painter
            .decode(VideoRtpCodec::H264, RED_BT709_HIGH, colour)
            .expect("a decoded texture")
    });
    assert_eq!(size, Some((320, 180)));
    let [blue, green, red, _] = pixel_seen_by_another_device(&screen).expect("a readable texture");
    assert!(red > 225 && green < 12 && blue < 12, "{red} {green} {blue}");
}

#[test]
fn broken_video_falls_back_after_its_attempts() {
    let _apartment = Apartment::enter();
    let Some(screen) = Screen::open(Adapter::default()) else {
        return;
    };
    let mut painter = Painter::new(screen);
    let codec = VideoRtpCodec::H264;
    while painter.uses_hardware(codec, true) {
        assert!(
            painter
                .decode(codec, &[0, 0, 0, 1], Colour::UNSPECIFIED)
                .is_err()
        );
    }
    assert!(!painter.uses_hardware(codec, false));
    painter
        .upload(&[0; 4 * 4 * 4], 4, 4)
        .expect("the software path still draws");
}

#[test]
fn encoded_frames_decode_to_the_same_picture() {
    let _apartment = Apartment::enter();
    let shape = Shape {
        codec: VideoRtpCodec::H264,
        width: 640,
        height: 360,
        framerate: 30,
        screen: true,
    };
    let any = MFT_ENUM_FLAG_SYNCMFT | MFT_ENUM_FLAG_ASYNCMFT;
    let mut encoder = match HardwareEncoder::open_from(any, shape, 1_000_000) {
        Ok(encoder) => encoder,
        Err(error) => {
            eprintln!("skipped: no encoder ({error})");
            return;
        }
    };
    let forces = encoder.forces_keyframes();
    let mut decoder = openh264::decoder::Decoder::new().expect("a decoder");
    let mut outputs = Vec::new();
    for index in 0..150_u64 {
        let frame = Frame {
            width: 640,
            height: 360,
            y: vec![180; 640 * 360],
            u: vec![90; 320 * 180],
            v: vec![160; 320 * 180],
            captured_us: 0,
        };
        encoder.set_bitrate(1_000_000 + index as u32 * 10_000);
        let encoded = encoder
            .encode(&frame, index * 33_333, index == 20 && forces)
            .expect("an encoded frame");
        outputs.extend(encoded);
    }
    assert!(outputs.len() > 20, "only {} frames", outputs.len());
    assert!(outputs[0].keyframe);
    assert_eq!(outputs[0].captured_us, 0);
    assert!(!forces || outputs.iter().skip(1).any(|output| output.keyframe));
    assert!(outputs.is_sorted_by_key(|output| output.captured_us));
    let picture = decoder
        .decode(&outputs[0].data)
        .expect("valid video")
        .expect("a picture");
    assert_eq!(picture.dimensions(), (640, 360));
    let (y_stride, u_stride, v_stride) = picture.strides();
    assert!(picture.y()[y_stride * 100 + 300].abs_diff(180) < 4);
    assert!(picture.u()[u_stride * 50 + 100].abs_diff(90) < 4);
    assert!(picture.v()[v_stride * 50 + 100].abs_diff(160) < 4);
}
