// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::send::ladder::{CAMERA_BACKUP_LAYER, is_camera_backup_layer, ladder};
use fluxer_voice_client_core::session::VIDEO_LAYERS_MAX;
use fluxer_voice_client_core::{
    EncodeLimits, EncoderSettings, LayerLimit, Micros, VideoRtpCodec, VideoTrack,
};

use super::upstream::stepdown::{EncodeFormat, PressureStepDown, StepDown, pressure_frame_rate};
use super::{EncodedFrame, LayerControl};
use crate::command::{ConnectionHandle, EncoderPreference};

const LAYERS: usize = VIDEO_LAYERS_MAX as usize;
const SCALE_FULL: u32 = 1_000;
const PRESSURE_CAMERA_SHORT_EDGE_MIN: u32 = 180;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Backup {
    pub codec: VideoRtpCodec,
    pub quality: u8,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct TrackCodecs {
    pub codec: VideoRtpCodec,
    pub backup: Option<Backup>,
}

impl Default for TrackCodecs {
    fn default() -> Self {
        Self {
            codec: VideoRtpCodec::H264,
            backup: None,
        }
    }
}

#[derive(Debug, Default)]
struct Layer {
    limit: Option<LayerLimit>,
    target_bps: Option<u32>,
    keyframe: bool,
    sent: Option<LayerControl>,
    reported: Option<EncoderSettings>,
}

pub struct Publisher {
    track: VideoTrack,
    connection: ConnectionHandle,
    encoder: EncoderPreference,
    published: bool,
    codecs: TrackCodecs,
    limits: Option<EncodeLimits>,
    layers: [Layer; LAYERS],
    step_down: StepDown,
    pressure: PressureStepDown,
    short_edge: Option<u32>,
    shown_encoder: Option<(VideoRtpCodec, bool)>,
    shown_framerate: Option<u32>,
}

impl Publisher {
    pub fn new(
        track: VideoTrack,
        connection: ConnectionHandle,
        encoder: EncoderPreference,
    ) -> Self {
        Self {
            track,
            connection,
            encoder,
            published: false,
            codecs: TrackCodecs::default(),
            limits: None,
            layers: Default::default(),
            step_down: StepDown::new(),
            pressure: PressureStepDown::default(),
            short_edge: None,
            shown_encoder: None,
            shown_framerate: None,
        }
    }

    pub fn set_layers(&mut self, limits: &[LayerLimit]) {
        let mut raised = false;
        for (index, layer) in self.layers.iter_mut().enumerate() {
            let next = limits.iter().copied().find(|limit| {
                limit.grant.track == self.track && usize::from(limit.grant.layer) == index
            });
            raised |= layer.limit.zip(next).is_some_and(|(before, after)| {
                after.grant.max_bitrate_bps > before.grant.max_bitrate_bps
            });
            layer.limit = next;
        }
        if raised {
            self.step_down.reset();
        }
    }

    pub fn set_encode_limits(&mut self, limits: EncodeLimits) {
        self.step_down.set_preference(limits.degradation);
        self.limits = Some(limits);
    }

    pub fn set_codecs(&mut self, codecs: TrackCodecs) {
        if codecs.codec != self.codecs.codec {
            self.step_down.reset();
        }
        self.codecs = codecs;
    }

    pub fn set_published(&mut self, published: bool) {
        self.published = published;
        self.step_down.reset();
        self.short_edge = None;
        self.shown_encoder = None;
        for layer in &mut self.layers {
            layer.target_bps = None;
            layer.keyframe = published;
            layer.sent = None;
            if published {
                layer.reported = None;
            }
        }
    }

    pub fn set_target(&mut self, layer: u8, bps: u32) {
        if let Some(layer) = self.layers.get_mut(usize::from(layer)) {
            let suspended = layer.target_bps.replace(bps) == Some(0);
            layer.keyframe |= suspended && bps > 0;
        }
    }

    pub fn request_keyframe(&mut self, layer: u8) {
        if let Some(layer) = self.layers.get_mut(usize::from(layer)) {
            layer.keyframe = true;
        }
    }

    pub fn follow_pressure(&mut self, steps: u8, now: Micros) {
        self.pressure.observe(steps, now.0);
    }

    pub fn backup_rung(&self) -> Option<u8> {
        if !self.published || self.track != VideoTrack::Camera {
            return None;
        }
        self.layers[usize::from(CAMERA_BACKUP_LAYER)].limit?;
        let quality = self.codecs.backup?.quality;
        let rungs = ladder(self.track);
        let rung = rungs
            .iter()
            .rposition(|rung| rung.quality <= quality)
            .unwrap_or(0);
        self.layers[rung].limit?;
        u8::try_from(rung).ok()
    }

    pub fn accept(&mut self, frame: &EncodedFrame, now: Micros) -> Option<EncoderSettings> {
        let index = usize::from(frame.layer);
        let settings = EncoderSettings {
            width: frame.width,
            height: frame.height,
            framerate: frame.framerate.max(1),
            bitrate_bps: frame.bitrate,
        };
        let layer = self.layers.get_mut(index)?;
        let changed = layer.reported != Some(settings);
        layer.reported = Some(settings);
        if Some(index) == self.top_layer() && frame.codec == self.codecs.codec {
            self.adapt(frame, now);
        }
        (changed && !is_camera_backup_layer(self.track, frame.layer)).then_some(settings)
    }

    pub fn changes_encoder(&mut self, frame: &EncodedFrame) -> bool {
        let encoder = (frame.codec, frame.hardware);
        self.top_layer() == Some(usize::from(frame.layer))
            && self.shown_encoder.replace(encoder) != Some(encoder)
    }

    pub fn take_lowered_framerate(&mut self) -> Option<Option<u32>> {
        let lowered = self
            .step_down
            .frame_rate_cap()
            .filter(|_| self.published && self.track == VideoTrack::Screen);
        (std::mem::replace(&mut self.shown_framerate, lowered) != lowered).then_some(lowered)
    }

    pub fn take_idle(&mut self) -> Vec<u8> {
        let mut idle = Vec::new();
        for index in 0..VIDEO_LAYERS_MAX {
            if !self.is_active(index)
                && self.layers[usize::from(index)].reported.take().is_some()
                && !is_camera_backup_layer(self.track, index)
            {
                idle.push(index);
            }
        }
        idle
    }

    pub fn take_controls(&mut self) -> Vec<(LayerControl, bool)> {
        if !self.published {
            return Vec::new();
        }
        let layers = match self.track {
            VideoTrack::Camera => VIDEO_LAYERS_MAX,
            VideoTrack::Screen => 1,
        };
        (0..layers)
            .filter_map(|index| {
                let control = self.control(index);
                let layer = &mut self.layers[usize::from(index)];
                let resumed = control.active && layer.sent.is_some_and(|sent| !sent.active);
                let keyframe = (std::mem::take(&mut layer.keyframe) || resumed) && control.active;
                let changed = layer.sent != Some(control);
                layer.sent = Some(control);
                (changed || keyframe).then_some((control, keyframe))
            })
            .collect()
    }

    fn top_layer(&self) -> Option<usize> {
        (0..ladder(self.track).len() as u8)
            .rev()
            .find(|layer| self.is_active(*layer))
            .map(usize::from)
    }

    fn is_active(&self, index: u8) -> bool {
        let layer = &self.layers[usize::from(index)];
        self.published
            && layer.target_bps != Some(0)
            && layer.limit.is_some_and(|limit| limit.active)
            && self.limits.is_none_or(|limits| limits.active)
            && (!is_camera_backup_layer(self.track, index) || self.backup_rung().is_some())
    }

    fn adapt(&mut self, frame: &EncodedFrame, now: Micros) {
        let scale = self.layers[usize::from(frame.layer)]
            .sent
            .map_or(SCALE_FULL, |sent| sent.scale_permille)
            .max(1);
        let full = |edge: u32| edge.saturating_mul(SCALE_FULL) / scale;
        let format = EncodeFormat {
            width: full(frame.width),
            height: full(frame.height),
            frame_rate: frame.framerate.max(1),
        };
        self.short_edge = Some(format.width.min(format.height));
        let target = u64::from(frame.bitrate) * u64::from(SCALE_FULL * SCALE_FULL)
            / u64::from(scale * scale);
        let target = u32::try_from(target).unwrap_or(u32::MAX);
        if target > 0 {
            self.step_down.record_bandwidth(now.0, target, format);
        }
        self.step_down
            .record(now.0, u64::from(frame.encode_us), format);
    }

    fn scale(&self, layer: u8) -> u32 {
        ladder(self.track)
            .get(usize::from(layer))
            .map_or(1, |rung| rung.scale_down_by)
    }

    fn scale_permille(&self, rung: u8) -> u32 {
        let scale = SCALE_FULL / self.scale(rung);
        let steps = u32::from(self.pressure.steps());
        if self.track == VideoTrack::Screen || steps == 0 {
            return scale;
        }
        let short_edge = self
            .short_edge
            .map_or(u32::MAX, |edge| edge / self.scale(rung));
        if short_edge <= PRESSURE_CAMERA_SHORT_EDGE_MIN {
            return scale;
        }
        let floor = scale.saturating_mul(PRESSURE_CAMERA_SHORT_EDGE_MIN) / short_edge;
        (scale >> steps).max(floor)
    }

    fn max_framerate(&self, layer: &Layer) -> u32 {
        let granted = [
            self.limits.map(|limits| limits.max_framerate),
            layer.limit.map(|limit| limit.grant.max_framerate),
            self.step_down.frame_rate_cap(),
        ]
        .into_iter()
        .flatten()
        .filter(|framerate| *framerate > 0)
        .min()
        .unwrap_or(0);
        match self.track {
            VideoTrack::Screen if granted > 0 => {
                pressure_frame_rate(granted, self.pressure.steps())
            }
            _ => granted,
        }
    }

    fn control(&self, index: u8) -> LayerControl {
        let layer = &self.layers[usize::from(index)];
        let backup = is_camera_backup_layer(self.track, index)
            .then(|| self.codecs.backup.zip(self.backup_rung()))
            .flatten();
        let codec = backup.map_or(self.codecs.codec, |(backup, _)| backup.codec);
        let rung = backup.map_or(index, |(_, rung)| rung);
        let ceiling = layer.limit.map_or(0, |limit| limit.grant.max_bitrate_bps);
        LayerControl {
            connection: self.connection,
            layer: index,
            codec,
            encoder: self.encoder,
            scale_permille: self.scale_permille(rung),
            bitrate_bps: match layer.target_bps {
                Some(target) if target > 0 => target.min(ceiling.max(1)),
                _ => ceiling,
            },
            max_framerate: self.max_framerate(layer),
            max_long_edge: self.limits.map_or(0, |limits| limits.max_long_edge),
            max_short_edge: self.step_down.short_edge_cap().unwrap_or(0),
            max_pixels: self.limits.map_or(0, |limits| limits.max_pixels),
            active: self.is_active(index),
        }
    }
}

#[cfg(test)]
mod tests {
    use fluxer_voice_client_core::{DegradationPreference, LayerGrant, TemporalLayer};

    use super::*;

    const SECOND: u64 = 1_000_000;

    fn limit(track: VideoTrack, layer: u8, max_bitrate_bps: u32) -> LayerLimit {
        LayerLimit {
            grant: LayerGrant {
                track,
                layer,
                max_bitrate_bps,
                max_framerate: 60,
            },
            max_pixels: None,
            max_long_edge: None,
            active: true,
        }
    }

    fn limits(degradation: DegradationPreference) -> EncodeLimits {
        EncodeLimits {
            max_pixels: 1_920 * 1_080,
            max_long_edge: 1_920,
            max_framerate: 60,
            degradation,
            active: true,
        }
    }

    fn camera() -> Publisher {
        let mut publisher = Publisher::new(VideoTrack::Camera, 1, EncoderPreference::Automatic);
        publisher.set_layers(&[
            limit(VideoTrack::Camera, 0, 150_000),
            limit(VideoTrack::Camera, 1, 500_000),
            limit(VideoTrack::Camera, 2, 2_500_000),
            limit(VideoTrack::Camera, 3, 2_500_000),
        ]);
        publisher.set_encode_limits(limits(DegradationPreference::MaintainFramerate));
        publisher
    }

    fn screen() -> Publisher {
        let mut publisher = Publisher::new(VideoTrack::Screen, 2, EncoderPreference::Automatic);
        publisher.set_layers(&[limit(VideoTrack::Screen, 0, 50_000_000)]);
        publisher.set_encode_limits(limits(DegradationPreference::MaintainResolution));
        publisher
    }

    fn controls(publisher: &mut Publisher) -> Vec<LayerControl> {
        publisher
            .take_controls()
            .into_iter()
            .map(|(control, _)| control)
            .collect()
    }

    fn frame(layer: u8, bitrate: u32, encode_us: u32) -> EncodedFrame {
        EncodedFrame {
            layer,
            codec: VideoRtpCodec::H264,
            data: Vec::new(),
            captured_us: 0,
            width: 1_920,
            height: 1_080,
            framerate: 60,
            bitrate,
            encode_us,
            temporal: TemporalLayer::SINGLE,
            hardware: true,
            keyframe: false,
        }
    }

    #[test]
    fn nothing_is_encoded_before_the_track_is_published() {
        let mut publisher = camera();
        assert!(publisher.take_controls().is_empty());
        publisher.set_published(true);
        let first = publisher.take_controls();
        assert_eq!(first.len(), 4);
        let active: Vec<bool> = first.iter().map(|(control, _)| control.active).collect();
        assert_eq!(active, vec![true, true, true, false]);
        assert!(first[..3].iter().all(|(_, keyframe)| *keyframe));
        assert!(publisher.take_controls().is_empty());
        assert_eq!(first[0].0.bitrate_bps, 150_000);
        assert_eq!(first[2].0.scale_permille, 1_000);
    }

    #[test]
    fn a_layer_pauses_at_a_zero_bitrate_and_returns_with_a_keyframe() {
        let mut publisher = camera();
        publisher.set_published(true);
        publisher.take_controls();
        publisher.set_target(2, 0);
        let paused = publisher.take_controls();
        assert_eq!(paused.len(), 1);
        assert_eq!((paused[0].0.layer, paused[0].0.active), (2, false));
        publisher.set_target(2, 900_000);
        let resumed = publisher.take_controls();
        assert_eq!(resumed.len(), 1);
        assert!(resumed[0].0.active && resumed[0].1);
        assert_eq!(resumed[0].0.bitrate_bps, 900_000);
    }

    #[test]
    fn a_backup_copies_the_rung_its_viewers_need() {
        let mut publisher = camera();
        publisher.set_codecs(TrackCodecs {
            codec: VideoRtpCodec::Av1,
            backup: Some(Backup {
                codec: VideoRtpCodec::H264,
                quality: 60,
            }),
        });
        assert_eq!(publisher.backup_rung(), None);
        publisher.set_published(true);
        assert_eq!(publisher.backup_rung(), Some(1));
        let backup = controls(&mut publisher)[3];
        assert_eq!(backup.codec, VideoRtpCodec::H264);
        assert_eq!(backup.scale_permille, 500);
        assert!(backup.active);
        publisher.set_codecs(TrackCodecs {
            codec: VideoRtpCodec::Av1,
            backup: None,
        });
        assert_eq!(publisher.backup_rung(), None);
        let ended = controls(&mut publisher);
        assert_eq!(ended.len(), 1);
        assert!(!ended[0].active);
    }

    #[test]
    fn a_new_codec_reaches_every_layer() {
        let mut publisher = camera();
        publisher.set_published(true);
        publisher.take_controls();
        publisher.set_codecs(TrackCodecs {
            codec: VideoRtpCodec::Vp8,
            backup: None,
        });
        let changed = controls(&mut publisher);
        assert!(changed.len() >= 3);
        assert!(
            changed
                .iter()
                .all(|control| control.codec == VideoRtpCodec::Vp8)
        );
    }

    #[test]
    fn a_starved_screen_lowers_its_frame_rate_and_recovers() {
        let mut publisher = screen();
        publisher.set_published(true);
        publisher.take_controls();
        let mut now = 0;
        let mut send = |publisher: &mut Publisher, bitrate: u32, seconds: u64| {
            for _ in 0..seconds * 60 {
                publisher.accept(&frame(0, bitrate, 1_000), Micros(now));
                now += SECOND / 60;
            }
        };
        send(&mut publisher, 600_000, 5);
        let lowered = controls(&mut publisher);
        assert_eq!(
            lowered.last().map(|control| control.max_framerate),
            Some(30)
        );
        assert_eq!(
            lowered.last().map(|control| control.max_short_edge),
            Some(0)
        );
        assert_eq!(publisher.take_lowered_framerate(), Some(Some(30)));
        assert_eq!(publisher.take_lowered_framerate(), None);
        send(&mut publisher, 9_000_000, 14);
        let restored = controls(&mut publisher);
        assert_eq!(
            restored.last().map(|control| control.max_framerate),
            Some(60)
        );
        assert_eq!(publisher.take_lowered_framerate(), Some(None));
    }

    #[test]
    fn an_encoder_that_cannot_keep_up_steps_down() {
        let mut publisher = camera();
        publisher.set_published(true);
        publisher.take_controls();
        for index in 0..60 * 13 {
            publisher.accept(&frame(2, 8_000_000, 40_000), Micros(index * SECOND / 60));
        }
        let lowered = controls(&mut publisher);
        assert!(
            lowered.iter().any(|control| control.max_short_edge == 720),
            "{lowered:?}"
        );
    }

    #[test]
    fn heat_shrinks_the_camera_and_slows_the_screen() {
        let mut camera = camera();
        camera.set_published(true);
        camera.take_controls();
        camera.accept(&frame(2, 2_500_000, 1_000), Micros(0));
        camera.follow_pressure(1, Micros(0));
        let scales: Vec<u32> = controls(&mut camera)
            .iter()
            .map(|control| control.scale_permille)
            .collect();
        assert_eq!(scales, vec![166, 250, 500, 500]);
        let mut screen = screen();
        screen.set_published(true);
        screen.take_controls();
        screen.follow_pressure(1, Micros(0));
        assert_eq!(controls(&mut screen)[0].max_framerate, 30);
    }

    #[test]
    fn the_encoder_of_the_top_layer_is_reported_when_it_changes() {
        let mut publisher = camera();
        publisher.set_published(true);
        controls(&mut publisher);
        assert!(!publisher.changes_encoder(&frame(0, 100_000, 1_000)));
        assert!(publisher.changes_encoder(&frame(2, 1_000_000, 1_000)));
        assert!(!publisher.changes_encoder(&frame(2, 1_000_000, 1_000)));
        let software = EncodedFrame {
            hardware: false,
            ..frame(2, 1_000_000, 1_000)
        };
        assert!(publisher.changes_encoder(&software));
        publisher.set_published(false);
        publisher.set_published(true);
        assert!(publisher.changes_encoder(&software));
    }

    #[test]
    fn an_idle_layer_is_reported_once() {
        let mut publisher = camera();
        publisher.set_published(true);
        assert!(publisher.accept(&frame(1, 1, 1), Micros(0)).is_some());
        assert!(publisher.accept(&frame(1, 1, 1), Micros(1)).is_none());
        assert!(publisher.take_idle().is_empty());
        publisher.set_target(1, 0);
        assert_eq!(publisher.take_idle(), vec![1]);
        assert!(publisher.take_idle().is_empty());
    }
}
