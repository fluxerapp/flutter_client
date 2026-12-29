// SPDX-License-Identifier: AGPL-3.0-or-later

use ogg::writing::{PacketWriteEndInfo, PacketWriter};
use opusic_c::{Application, Bitrate, Channels, Encoder, SampleRate, Signal};

use super::{Clip, SAMPLE_RATE};
use crate::audio::io::convert::i16_to_f32;

const BITRATE: u32 = 96_000;
const COMPLEXITY: u8 = 10;
const FRAME: usize = 960;
const PACKET_BYTES_MAX: usize = 4_000;
const PACKETS_PER_PAGE: usize = 50;
const SERIAL: u32 = 1;
const VENDOR: &[u8] = b"fluxer";

pub fn encode(clip: &Clip) -> Option<Vec<u8>> {
    let mut encoder = Encoder::new(Channels::Mono, SampleRate::Hz48000, Application::Audio).ok()?;
    encoder.set_bitrate(Bitrate::Value(BITRATE)).ok()?;
    encoder.set_complexity(COMPLEXITY).ok()?;
    encoder.set_signal(Signal::Music).ok()?;
    let skip = encoder.get_look_ahead().ok()? as usize;

    let mut pcm = mono(clip);
    let end = skip + pcm.len();
    pcm.resize(end.next_multiple_of(FRAME), 0.0);

    let mut writer = PacketWriter::new(Vec::new());
    writer
        .write_packet(head(skip), SERIAL, PacketWriteEndInfo::EndPage, 0)
        .ok()?;
    writer
        .write_packet(tags(), SERIAL, PacketWriteEndInfo::EndPage, 0)
        .ok()?;
    let mut packet = vec![0; PACKET_BYTES_MAX];
    let packets = pcm.len() / FRAME;
    for (index, frame) in pcm.as_chunks::<FRAME>().0.iter().enumerate() {
        let length = encoder.encode_float_to_slice(frame, &mut packet).ok()?;
        let last = index + 1 == packets;
        let info = if last {
            PacketWriteEndInfo::EndStream
        } else if (index + 1).is_multiple_of(PACKETS_PER_PAGE) {
            PacketWriteEndInfo::EndPage
        } else {
            PacketWriteEndInfo::NormalPacket
        };
        let position = if last { end } else { (index + 1) * FRAME };
        writer
            .write_packet(packet[..length].to_vec(), SERIAL, info, position as u64)
            .ok()?;
    }
    Some(writer.into_inner())
}

fn mono(clip: &Clip) -> Vec<f32> {
    clip.samples
        .chunks_exact(clip.channels)
        .map(|frame| frame.iter().copied().map(i16_to_f32).sum::<f32>() / clip.channels as f32)
        .collect()
}

fn head(skip: usize) -> Vec<u8> {
    let mut head = b"OpusHead\x01\x01".to_vec();
    head.extend_from_slice(&u16::try_from(skip).unwrap_or_default().to_le_bytes());
    head.extend_from_slice(&SAMPLE_RATE.to_le_bytes());
    head.extend_from_slice(&[0, 0, 0]);
    head
}

fn tags() -> Vec<u8> {
    let mut tags = b"OpusTags".to_vec();
    tags.extend_from_slice(&(VENDOR.len() as u32).to_le_bytes());
    tags.extend_from_slice(VENDOR);
    tags.extend_from_slice(&0_u32.to_le_bytes());
    tags
}
