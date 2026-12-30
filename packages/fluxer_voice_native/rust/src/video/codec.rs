// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoRtpCodec;
use fluxer_voice_protocol::media_contract::VOICE_VIDEO_CODECS;
use fluxer_voice_protocol::signalling::VOICE_CAMERA_VIDEO_CODECS;
use serde::Deserialize;
use serde_json::{Value, json};

const CAMERA_CODECS_PINNED_MIN: usize = 2;

#[derive(Debug, Clone, PartialEq, Eq, Deserialize)]
pub struct CodecSupport {
    pub name: String,
    #[serde(default)]
    pub encode: bool,
    #[serde(default)]
    pub decode: bool,
    #[serde(default)]
    pub preferred: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Direction {
    Encode,
    Decode,
}

#[derive(Debug, Clone, Copy)]
struct Entry {
    name: &'static str,
    codec: VideoRtpCodec,
    priority: u32,
    encode: bool,
    decode: bool,
}

#[derive(Debug, Clone, Default)]
pub struct CodecSet(Vec<Entry>);

impl CodecSet {
    pub fn new(support: &[CodecSupport]) -> Self {
        let find = |name: &str| {
            support
                .iter()
                .find(|support| support.name.eq_ignore_ascii_case(name))
        };
        let pinned = VOICE_CAMERA_VIDEO_CODECS
            .iter()
            .filter(|name| find(name).is_some_and(|support| support.encode))
            .count()
            >= CAMERA_CODECS_PINNED_MIN;
        let mut entries: Vec<(bool, Entry)> = VOICE_VIDEO_CODECS
            .iter()
            .filter_map(|reference| {
                let support = find(reference.protocol_name)?;
                let encode = support.encode
                    && (pinned || VOICE_CAMERA_VIDEO_CODECS.contains(&reference.protocol_name));
                let entry = Entry {
                    name: reference.protocol_name,
                    codec: VideoRtpCodec::from_protocol_name(reference.protocol_name)?,
                    priority: reference.priority,
                    encode,
                    decode: support.decode,
                };
                (encode || support.decode).then_some((encode && support.preferred, entry))
            })
            .collect();
        let priorities: Vec<u32> = entries.iter().map(|(_, entry)| entry.priority).collect();
        entries.sort_by_key(|(preferred, _)| !preferred);
        Self(
            entries
                .into_iter()
                .zip(priorities)
                .map(|((_, entry), priority)| Entry { priority, ..entry })
                .collect(),
        )
    }

    pub fn pins_camera(&self) -> bool {
        self.0
            .iter()
            .filter(|entry| entry.encode && VOICE_CAMERA_VIDEO_CODECS.contains(&entry.name))
            .count()
            >= CAMERA_CODECS_PINNED_MIN
    }

    #[cfg(test)]
    pub fn encodes(&self, codec: VideoRtpCodec) -> bool {
        self.0
            .iter()
            .any(|entry| entry.encode && entry.codec == codec)
    }

    pub fn encodes_any(&self) -> bool {
        self.0.iter().any(|entry| entry.encode)
    }

    pub fn withdraw(&mut self, codec: VideoRtpCodec, direction: Direction) -> bool {
        let Some(entry) = self.0.iter_mut().find(|entry| entry.codec == codec) else {
            return false;
        };
        let supported = match direction {
            Direction::Encode => &mut entry.encode,
            Direction::Decode => &mut entry.decode,
        };
        let changed = std::mem::take(supported);
        self.0.retain(|entry| entry.encode || entry.decode);
        changed
    }

    pub fn advertisement(&self) -> Value {
        let mut codecs = vec![json!({
            "name": "opus",
            "type": "audio",
            "priority": 1_000,
            "payload_type": 120,
        })];
        for reference in &VOICE_VIDEO_CODECS {
            let entry = self
                .0
                .iter()
                .find(|entry| entry.name == reference.protocol_name);
            if let Some(entry) = entry {
                codecs.push(json!({
                    "name": reference.protocol_name,
                    "type": "video",
                    "priority": entry.priority,
                    "payload_type": reference.payload_type,
                    "rtx_payload_type": reference.rtx_payload_type,
                    "encode": entry.encode,
                    "decode": entry.decode,
                }));
            }
        }
        Value::Array(codecs)
    }
}

pub fn codec_of(id: u8) -> Option<VideoRtpCodec> {
    VideoRtpCodec::ALL
        .into_iter()
        .find(|codec| *codec as u8 == id)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn support(name: &str, encode: bool, decode: bool, preferred: bool) -> CodecSupport {
        CodecSupport {
            name: name.to_owned(),
            encode,
            decode,
            preferred,
        }
    }

    fn priority(codecs: &Value, name: &str) -> Option<u64> {
        codecs
            .as_array()?
            .iter()
            .find(|codec| codec["name"] == name)?["priority"]
            .as_u64()
    }

    #[test]
    fn only_supported_video_codecs_are_offered() {
        let audio_only = CodecSet::new(&[]).advertisement();
        assert_eq!(audio_only.as_array().map(Vec::len), Some(1));
        let video = CodecSet::new(&[support("h264", false, true, false)]).advertisement();
        assert_eq!(video[1]["name"], "H264");
        assert_eq!(video[1]["encode"], false);
        assert_eq!(video[1]["decode"], true);
    }

    #[test]
    fn preferred_encoders_rank_first() {
        let codecs = CodecSet::new(&[
            support("AV1", true, true, false),
            support("H265", true, true, true),
            support("H264", true, true, true),
            support("VP8", true, true, false),
            support("VP9", false, true, false),
        ])
        .advertisement();
        assert_eq!(priority(&codecs, "H265"), Some(1_000));
        assert_eq!(priority(&codecs, "H264"), Some(2_000));
        assert_eq!(priority(&codecs, "AV1"), Some(3_000));
        assert_eq!(priority(&codecs, "VP8"), Some(4_000));
        assert_eq!(priority(&codecs, "VP9"), Some(5_000));
    }

    #[test]
    fn a_screen_only_codec_needs_a_pinned_camera() {
        let hevc = support("H265", true, true, true);
        let alone = CodecSet::new(&[hevc.clone(), support("H264", true, true, true)]);
        assert!(!alone.pins_camera());
        assert!(!alone.encodes(VideoRtpCodec::H265));
        assert!(alone.encodes(VideoRtpCodec::H264));
        let pinned = CodecSet::new(&[
            hevc,
            support("H264", true, true, true),
            support("VP8", true, true, false),
        ]);
        assert!(pinned.pins_camera());
        assert!(pinned.encodes(VideoRtpCodec::H265));
    }

    #[test]
    fn a_withdrawn_codec_keeps_its_other_direction() {
        let mut codecs = CodecSet::new(&[
            support("H264", true, true, true),
            support("VP8", false, true, false),
        ]);
        assert!(codecs.withdraw(VideoRtpCodec::H264, Direction::Encode));
        assert!(!codecs.withdraw(VideoRtpCodec::H264, Direction::Encode));
        assert!(!codecs.encodes_any());
        assert!(codecs.withdraw(VideoRtpCodec::Vp8, Direction::Decode));
        let advertised = codecs.advertisement();
        assert_eq!(advertised.as_array().map(Vec::len), Some(2));
        assert_eq!(advertised[1]["name"], "H264");
        assert_eq!(advertised[1]["decode"], true);
    }

    #[test]
    fn codec_ids_match_the_protocol() {
        for reference in &VOICE_VIDEO_CODECS {
            let codec = codec_of(reference.codec_id).expect("a known codec");
            assert_eq!(
                VideoRtpCodec::from_protocol_name(reference.protocol_name),
                Some(codec)
            );
        }
        assert_eq!(codec_of(0), None);
    }
}
