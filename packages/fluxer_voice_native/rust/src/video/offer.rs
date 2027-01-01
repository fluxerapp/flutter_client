// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoTrack;
use fluxer_voice_client_core::send::ladder::ladder;
use fluxer_voice_protocol::signalling::{VOICE_BACKUP_VIDEO_QUALITY_MAX, VOICE_CAMERA_BACKUP_RID};
use serde_json::{Value, json};

use super::codec::CodecSet;

const BITRATE_MAX: u32 = 100_000_000;
const SCREEN_FRAMERATE: u32 = 120;
const CAMERA_FRAMERATE: u32 = 30;
const CAMERA_FRAMERATE_NEGOTIATED: u32 = 60;
const CAMERA_TOP_BITRATE: u32 = 2_500_000;
const CAMERA_MIDDLE_BITRATE: u32 = 500_000;
const CAMERA_LOW_BITRATE: u32 = 150_000;

fn camera_bitrate(quality: u8, negotiated: bool) -> u32 {
    match quality {
        100 if negotiated => BITRATE_MAX,
        100 => CAMERA_TOP_BITRATE,
        50 => CAMERA_MIDDLE_BITRATE,
        _ => CAMERA_LOW_BITRATE,
    }
}

pub fn offers(track: VideoTrack, codecs: &CodecSet, negotiated: bool) -> Vec<Value> {
    if !codecs.encodes_any() {
        return Vec::new();
    }
    let camera_framerate = if negotiated {
        CAMERA_FRAMERATE_NEGOTIATED
    } else {
        CAMERA_FRAMERATE
    };
    let rungs = ladder(track).iter().rev();
    match track {
        VideoTrack::Screen => rungs
            .map(|rung| {
                json!({
                    "type": "screen",
                    "rid": rung.rid,
                    "quality": rung.quality,
                    "active": true,
                    "max_bitrate": BITRATE_MAX,
                    "max_framerate": SCREEN_FRAMERATE,
                })
            })
            .collect(),
        VideoTrack::Camera => {
            let offer = |rid: &str, quality: u8, active: bool| {
                json!({
                    "type": "video",
                    "rid": rid,
                    "quality": quality,
                    "active": active,
                    "max_bitrate": camera_bitrate(quality, negotiated),
                    "max_framerate": camera_framerate,
                })
            };
            rungs
                .map(|rung| offer(rung.rid, rung.quality, true))
                .chain(codecs.pins_camera().then(|| {
                    offer(
                        VOICE_CAMERA_BACKUP_RID,
                        VOICE_BACKUP_VIDEO_QUALITY_MAX,
                        false,
                    )
                }))
                .collect()
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::video::codec::CodecSupport;

    fn codecs(names: &[&str]) -> CodecSet {
        let support: Vec<CodecSupport> = names
            .iter()
            .map(|name| CodecSupport {
                name: (*name).to_owned(),
                encode: true,
                decode: true,
                preferred: false,
            })
            .collect();
        CodecSet::new(&support)
    }

    fn summary(offers: &[Value]) -> Vec<(&str, u64, u64, bool)> {
        offers
            .iter()
            .map(|offer| {
                (
                    offer["rid"].as_str().expect("a rid"),
                    offer["max_bitrate"].as_u64().expect("a bitrate"),
                    offer["max_framerate"].as_u64().expect("a frame rate"),
                    offer["active"].as_bool().expect("a state"),
                )
            })
            .collect()
    }

    #[test]
    fn a_camera_offers_every_layer_and_a_backup_when_two_codecs_can_carry_it() {
        let camera = offers(VideoTrack::Camera, &codecs(&["H264", "VP8"]), false);
        assert_eq!(
            summary(&camera),
            vec![
                ("100", 2_500_000, 30, true),
                ("50", 500_000, 30, true),
                ("25", 150_000, 30, true),
                ("b", 2_500_000, 30, false),
            ]
        );
        assert_eq!(
            offers(VideoTrack::Camera, &codecs(&["H264"]), false).len(),
            3
        );
        assert!(offers(VideoTrack::Camera, &codecs(&[]), false).is_empty());
    }

    #[test]
    fn negotiated_limits_raise_the_offered_ceilings() {
        let camera = offers(VideoTrack::Camera, &codecs(&["H264"]), true);
        assert_eq!(
            summary(&camera),
            vec![
                ("100", 100_000_000, 60, true),
                ("50", 500_000, 60, true),
                ("25", 150_000, 60, true),
            ]
        );
        let screen = offers(VideoTrack::Screen, &codecs(&["H264"]), false);
        assert_eq!(summary(&screen), vec![("s100", 100_000_000, 120, true)]);
    }
}
