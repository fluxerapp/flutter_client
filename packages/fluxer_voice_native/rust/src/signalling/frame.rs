// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_protocol::signalling::VoiceOpcode;
use serde::Deserialize;
use serde_json::{Value, json};
use tokio_tungstenite::tungstenite::Message;
use url::Url;

pub fn text(op: VoiceOpcode, d: &Value) -> Message {
    Message::text(json!({"op": op.value(), "d": d}).to_string())
}

pub fn binary(op: VoiceOpcode, payload: &[u8]) -> Message {
    let mut frame = Vec::with_capacity(payload.len() + 1);
    frame.push(op.value());
    frame.extend_from_slice(payload);
    Message::binary(frame)
}

#[derive(Deserialize)]
struct Envelope {
    op: u32,
    #[serde(default)]
    d: Value,
    #[serde(default)]
    seq: Option<u16>,
}

pub enum Payload {
    Json(Value),
    Bytes(Vec<u8>),
}

pub struct Inbound {
    pub op: VoiceOpcode,
    pub seq: Option<u16>,
    pub payload: Payload,
}

pub enum Decoded {
    Frame(Inbound),
    Unknown(Option<u16>),
    Malformed,
}

pub fn decode_text(text: &str) -> Decoded {
    let Ok(envelope) = serde_json::from_str::<Envelope>(text) else {
        return Decoded::Malformed;
    };
    match VoiceOpcode::from_value(envelope.op) {
        Some(op) => Decoded::Frame(Inbound {
            op,
            seq: envelope.seq,
            payload: Payload::Json(envelope.d),
        }),
        None => Decoded::Unknown(envelope.seq),
    }
}

pub fn decode_binary(bytes: &[u8]) -> Decoded {
    let [high, low, op, payload @ ..] = bytes else {
        return Decoded::Malformed;
    };
    let seq = Some(u16::from_be_bytes([*high, *low]));
    match VoiceOpcode::from_value(u32::from(*op)) {
        Some(op) => Decoded::Frame(Inbound {
            op,
            seq,
            payload: Payload::Bytes(payload.to_vec()),
        }),
        None => Decoded::Unknown(seq),
    }
}

pub fn split_transition(payload: &[u8]) -> Option<(u16, Vec<u8>)> {
    let [high, low, rest @ ..] = payload else {
        return None;
    };
    Some((u16::from_be_bytes([*high, *low]), rest.to_vec()))
}

pub fn voice_url(endpoint: &str) -> Option<Url> {
    let mut url = Url::parse(endpoint).ok()?;
    if !matches!(url.scheme(), "ws" | "wss")
        || url.host_str().is_none()
        || !url.username().is_empty()
        || url.password().is_some()
    {
        return None;
    }
    let path = format!("{}/voice", url.path().trim_end_matches('/'));
    url.set_path(&path);
    url.set_query(Some("v=9&encoding=json"));
    url.set_fragment(None);
    Some(url)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn voice_url_keeps_prefix_and_drops_query() {
        let plain = voice_url("wss://voice.example.com").map(String::from);
        assert_eq!(
            plain.as_deref(),
            Some("wss://voice.example.com/voice?v=9&encoding=json")
        );
        let prefixed = voice_url("wss://chat.example.com/node-1/?a=b#c").map(String::from);
        assert_eq!(
            prefixed.as_deref(),
            Some("wss://chat.example.com/node-1/voice?v=9&encoding=json")
        );
        assert!(voice_url("https://voice.example.com").is_none());
        assert!(voice_url("wss://user:pass@voice.example.com").is_none());
    }

    #[test]
    fn unknown_opcodes_keep_their_sequence() {
        assert!(matches!(
            decode_text(r#"{"op": 250, "seq": 7}"#),
            Decoded::Unknown(Some(7))
        ));
        assert!(matches!(
            decode_binary(&[0, 8, 250, 1]),
            Decoded::Unknown(Some(8))
        ));
    }

    #[test]
    fn binary_frames_have_a_sequence_and_opcode() {
        let Decoded::Frame(frame) = decode_binary(&[0, 7, 0x1d, 0, 42, 1, 2]) else {
            panic!("frame expected");
        };
        assert_eq!(frame.op, VoiceOpcode::MlsAnnounceCommit);
        assert_eq!(frame.seq, Some(7));
        let Payload::Bytes(payload) = frame.payload else {
            panic!("bytes expected");
        };
        assert_eq!(split_transition(&payload), Some((42, vec![1, 2])));
        assert!(matches!(decode_binary(&[0]), Decoded::Malformed));
    }
}
