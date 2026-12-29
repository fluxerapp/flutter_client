// SPDX-License-Identifier: AGPL-3.0-or-later

use std::io::Cursor;

use opusic_c::{Channels, Decoder, SampleRate};
use rubato::audioadapter_buffers::direct::InterleavedSlice;
use rubato::{Fft, FixedSync, Resampler};
use symphonia::core::codecs::audio::well_known::CODEC_ID_OPUS;
use symphonia::core::codecs::audio::{AudioCodecParameters, AudioDecoder, AudioDecoderOptions};
use symphonia::core::errors::Error;
use symphonia::core::formats::probe::Hint;
use symphonia::core::formats::{FormatOptions, TrackType};
use symphonia::core::io::MediaSourceStream;
use symphonia::core::meta::MetadataOptions;
use symphonia::core::packet::Packet;

use super::{Clip, SAMPLE_RATE};
use crate::audio::io::convert::f32_to_i16;

const OPUS_FRAMES_MAX: usize = 5_760;
const RESAMPLER_CHUNK: usize = 1_024;

enum Codec {
    Opus {
        decoder: Decoder,
        channels: usize,
        skip: usize,
        scratch: Vec<f32>,
    },
    Other(Box<dyn AudioDecoder>),
}

struct Pcm {
    channels: usize,
    rate: u32,
    samples: Vec<f32>,
}

pub fn decode(bytes: Vec<u8>, seconds_max: u32, channels_max: u32) -> Option<Clip> {
    let pcm = read(
        bytes,
        seconds_max as usize,
        channels_max.clamp(1, 2) as usize,
    )?;
    let samples = resample(pcm.samples, pcm.channels, pcm.rate)?;
    Clip::new(pcm.channels, samples.into_iter().map(f32_to_i16).collect())
}

fn read(bytes: Vec<u8>, seconds_max: usize, channels_max: usize) -> Option<Pcm> {
    let source = MediaSourceStream::new(Box::new(Cursor::new(bytes)), Default::default());
    let mut format = symphonia::default::get_probe()
        .probe(
            &Hint::new(),
            source,
            FormatOptions::default(),
            MetadataOptions::default(),
        )
        .ok()?;
    let track = format.default_track(TrackType::Audio)?;
    let id = track.id;
    let params = track.codec_params.as_ref()?.audio()?.clone();
    let mut codec = Codec::open(&params, track.delay.unwrap_or_default() as usize)?;
    let mut rate = params.sample_rate.unwrap_or(SAMPLE_RATE);
    let mut channels = 0;
    let mut samples = Vec::new();
    let mut packet_samples = Vec::new();
    while let Ok(Some(packet)) = format.next_packet() {
        if packet.track_id != id {
            continue;
        }
        let (packet_channels, packet_rate) = codec.decode(&packet, &mut packet_samples)?;
        if packet_samples.is_empty() {
            continue;
        }
        if channels == 0 {
            channels = packet_channels.min(channels_max);
            rate = packet_rate;
        }
        append(&mut samples, &packet_samples, packet_channels, channels);
        if samples.len() / channels > seconds_max * rate as usize {
            return None;
        }
    }
    (channels > 0).then_some(Pcm {
        channels,
        rate,
        samples,
    })
}

impl Codec {
    fn open(params: &AudioCodecParameters, skip: usize) -> Option<Self> {
        if params.codec == CODEC_ID_OPUS {
            let mono = params
                .channels
                .as_ref()
                .is_some_and(|channels| channels.count() == 1);
            let (layout, channels) = if mono {
                (Channels::Mono, 1)
            } else {
                (Channels::Stereo, 2)
            };
            let decoder = Decoder::new(layout, SampleRate::Hz48000).ok()?;
            return Some(Self::Opus {
                decoder,
                channels,
                skip,
                scratch: vec![0.0; OPUS_FRAMES_MAX * channels],
            });
        }
        symphonia::default::get_codecs()
            .make_audio_decoder(params, &AudioDecoderOptions::default())
            .ok()
            .map(Self::Other)
    }

    fn decode(&mut self, packet: &Packet, out: &mut Vec<f32>) -> Option<(usize, u32)> {
        out.clear();
        match self {
            Self::Opus {
                decoder,
                channels,
                skip,
                scratch,
            } => {
                let frames = decoder
                    .decode_float_to_slice(&packet.data, scratch, false)
                    .unwrap_or_default();
                let start = frames.min(*skip);
                *skip -= start;
                let end = frames
                    - usize::try_from(packet.trim_end.get())
                        .ok()?
                        .min(frames - start);
                out.extend_from_slice(&scratch[start * *channels..end * *channels]);
                Some((*channels, SAMPLE_RATE))
            }
            Self::Other(decoder) => match decoder.decode(packet) {
                Ok(buffer) => {
                    let spec = buffer.spec();
                    let format = (spec.channels().count(), spec.rate());
                    out.resize(buffer.samples_interleaved(), 0.0);
                    buffer.copy_to_slice_interleaved(&mut out[..]);
                    Some(format)
                }
                Err(Error::DecodeError(_)) => Some((0, SAMPLE_RATE)),
                Err(_) => None,
            },
        }
    }
}

fn append(out: &mut Vec<f32>, packet: &[f32], from: usize, to: usize) {
    if from == to {
        out.extend_from_slice(packet);
        return;
    }
    for frame in packet.chunks_exact(from) {
        let mixed = frame.iter().sum::<f32>() / from as f32;
        out.extend(std::iter::repeat_n(mixed, to));
    }
}

fn resample(samples: Vec<f32>, channels: usize, rate: u32) -> Option<Vec<f32>> {
    if rate == SAMPLE_RATE || samples.is_empty() {
        return Some(samples);
    }
    let frames = samples.len() / channels;
    let input = InterleavedSlice::new(&samples, channels, frames).ok()?;
    let mut resampler = Fft::<f32>::new(
        rate as usize,
        SAMPLE_RATE as usize,
        RESAMPLER_CHUNK,
        channels,
        FixedSync::Input,
    )
    .ok()?;
    resampler
        .process_all(&input, frames, None)
        .ok()
        .map(|output| output.take_data())
}
