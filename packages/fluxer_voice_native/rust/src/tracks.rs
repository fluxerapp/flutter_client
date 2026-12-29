// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::{AudioSource, VideoTrack};

pub const TRACKS: [VideoTrack; 2] = [VideoTrack::Camera, VideoTrack::Screen];

#[derive(Debug, Default)]
pub struct PerTrack<T> {
    camera: T,
    screen: T,
}

impl<T> PerTrack<T> {
    pub fn new(build: impl Fn(VideoTrack) -> T) -> Self {
        Self {
            camera: build(VideoTrack::Camera),
            screen: build(VideoTrack::Screen),
        }
    }

    pub fn get(&self, track: VideoTrack) -> &T {
        match track {
            VideoTrack::Camera => &self.camera,
            VideoTrack::Screen => &self.screen,
        }
    }

    pub fn get_mut(&mut self, track: VideoTrack) -> &mut T {
        match track {
            VideoTrack::Camera => &mut self.camera,
            VideoTrack::Screen => &mut self.screen,
        }
    }
}

pub fn audio_source(track: VideoTrack) -> AudioSource {
    match track {
        VideoTrack::Camera => AudioSource::Microphone,
        VideoTrack::Screen => AudioSource::ScreenAudio,
    }
}

pub fn source_name(track: VideoTrack) -> &'static str {
    match track {
        VideoTrack::Camera => "camera",
        VideoTrack::Screen => "screen",
    }
}

pub fn screen_audio_ssrc(microphone_ssrc: u32) -> u32 {
    microphone_ssrc
        .checked_add(1)
        .unwrap_or_else(|| microphone_ssrc - 1)
}
