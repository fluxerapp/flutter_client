// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::{HashMap, HashSet};

use fluxer_voice_client_core::qoe::{VideoRenderMeter, VideoRenderStats};
use fluxer_voice_client_core::{Micros, PeerConnection, VideoRtpCodec, VideoTrack};

use crate::event::{VideoStatus, VideoWindow};

const FROZEN_AFTER: Micros = Micros(400_000);

pub type VideoKey = (PeerConnection, VideoTrack);

#[derive(Default)]
struct RemoteVideo {
    meter: VideoRenderMeter,
    counted: VideoRenderStats,
    codec: Option<VideoRtpCodec>,
    decoded_at: Option<Micros>,
    late: bool,
    frozen: bool,
    paused: bool,
    undecodable: bool,
    reported: VideoStatus,
}

impl RemoteVideo {
    fn status(&self) -> VideoStatus {
        if self.undecodable {
            VideoStatus::Undecodable
        } else if self.paused {
            VideoStatus::Paused
        } else if self.frozen {
            VideoStatus::Frozen
        } else {
            VideoStatus::Playing
        }
    }
}

#[derive(Default)]
pub struct RemoteVideos(HashMap<VideoKey, RemoteVideo>);

impl RemoteVideos {
    pub fn received(&mut self, key: VideoKey, codec: VideoRtpCodec, now: Micros) {
        let video = self.0.entry(key).or_default();
        video.codec = Some(codec);
        video.meter.received(now.0);
        let freezes = video.meter.stats().freeze_count;
        video.meter.observe(now.0);
        video.late |= video.meter.stats().freeze_count > freezes;
        video.frozen = video.late
            && video
                .decoded_at
                .is_some_and(|at| now.0.saturating_sub(at.0) >= FROZEN_AFTER.0);
    }

    pub fn decoded(&mut self, key: VideoKey, decode_micros: u64, now: Micros) {
        let Some(video) = self.0.get_mut(&key) else {
            return;
        };
        video.meter.decoded(decode_micros);
        video.meter.rendered(now.0);
        video.decoded_at = Some(now);
        video.late = false;
        video.frozen = false;
        video.undecodable = false;
    }

    pub fn set_paused(&mut self, paused: &HashSet<VideoKey>) {
        for key in paused {
            self.0.entry(*key).or_default();
        }
        for (key, video) in &mut self.0 {
            video.paused = paused.contains(key);
        }
    }

    pub fn refuse_codec(&mut self, codec: VideoRtpCodec) {
        for video in self.0.values_mut() {
            video.undecodable |= video.codec == Some(codec);
        }
    }

    pub fn stop(&mut self, key: VideoKey) -> bool {
        self.0
            .remove(&key)
            .is_some_and(|video| video.reported != VideoStatus::Playing)
    }

    pub fn clear(&mut self) -> Vec<VideoKey> {
        self.0
            .drain()
            .filter(|(_, video)| video.reported != VideoStatus::Playing)
            .map(|(key, _)| key)
            .collect()
    }

    pub fn take_changes(&mut self) -> Vec<(VideoKey, VideoStatus)> {
        self.0
            .iter_mut()
            .filter_map(|(key, video)| {
                let status = video.status();
                (std::mem::replace(&mut video.reported, status) != status).then_some((*key, status))
            })
            .collect()
    }

    pub fn window(&mut self) -> Option<VideoWindow> {
        let mut window = VideoWindow::default();
        for video in self.0.values_mut() {
            let stats = video.meter.stats();
            let counted = std::mem::replace(&mut video.counted, stats);
            window.freezes += stats.freeze_count;
            window.delay_us += stats.inter_frame_delay_micros - counted.inter_frame_delay_micros;
            window.squared_delay += (stats.squared_inter_frame_delay_micros
                - counted.squared_inter_frame_delay_micros)
                as f64;
        }
        (!self.0.is_empty()).then_some(window)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::signalling::peer;

    const FRAME: u64 = 33_333;

    fn camera() -> VideoKey {
        (peer("7", "phone").expect("a peer"), VideoTrack::Camera)
    }

    fn play(videos: &mut RemoteVideos, frames: u64) -> u64 {
        for index in 1..=frames {
            let now = Micros(index * FRAME);
            videos.received(camera(), VideoRtpCodec::H264, now);
            videos.decoded(camera(), 2_000, now);
        }
        frames * FRAME
    }

    #[test]
    fn a_picture_that_stops_while_data_arrives_is_frozen() {
        let mut videos = RemoteVideos::default();
        let end = play(&mut videos, 40);
        assert!(videos.take_changes().is_empty());
        videos.received(camera(), VideoRtpCodec::H264, Micros(end + 300_000));
        assert!(videos.take_changes().is_empty());
        videos.received(camera(), VideoRtpCodec::H264, Micros(end + 450_000));
        assert_eq!(videos.take_changes(), vec![(camera(), VideoStatus::Frozen)]);
        assert!(videos.take_changes().is_empty());
        videos.decoded(camera(), 2_000, Micros(end + 500_000));
        assert_eq!(
            videos.take_changes(),
            vec![(camera(), VideoStatus::Playing)]
        );
        assert_eq!(videos.window().map(|window| window.freezes), Some(1));
    }

    #[test]
    fn a_still_screen_is_not_frozen() {
        let mut videos = RemoteVideos::default();
        let end = play(&mut videos, 40);
        videos.received(camera(), VideoRtpCodec::H264, Micros(end + 20_000_000));
        assert!(videos.take_changes().is_empty());
    }

    #[test]
    fn the_server_pauses_and_resumes_a_video() {
        let mut videos = RemoteVideos::default();
        videos.set_paused(&HashSet::from([camera()]));
        assert_eq!(videos.take_changes(), vec![(camera(), VideoStatus::Paused)]);
        videos.set_paused(&HashSet::new());
        assert_eq!(
            videos.take_changes(),
            vec![(camera(), VideoStatus::Playing)]
        );
    }

    #[test]
    fn a_refused_codec_recovers_with_the_next_picture() {
        let mut videos = RemoteVideos::default();
        play(&mut videos, 2);
        videos.refuse_codec(VideoRtpCodec::Vp8);
        assert!(videos.take_changes().is_empty());
        videos.refuse_codec(VideoRtpCodec::H264);
        assert_eq!(
            videos.take_changes(),
            vec![(camera(), VideoStatus::Undecodable)]
        );
        assert_eq!(videos.clear(), vec![camera()]);
        assert_eq!(videos.window(), None);
    }

    #[test]
    fn the_window_gives_the_frame_rate() {
        let mut videos = RemoteVideos::default();
        play(&mut videos, 31);
        let window = videos.window().expect("a window");
        let rate = window.delay_us as f64 * 1e6 / window.squared_delay;
        assert!((rate - 30.0).abs() < 0.1, "{rate}");
        assert_eq!(videos.window().map(|window| window.delay_us), Some(0));
    }
}
