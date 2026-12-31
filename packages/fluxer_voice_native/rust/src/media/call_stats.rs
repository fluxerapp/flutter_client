// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::HashMap;
use std::time::Duration;

use fluxer_voice_client_core::qoe::{AudioPlayoutStats, estimate_mouth_to_ear_micros};
use fluxer_voice_client_core::{SessionStats, SsrcKind};

use super::playout::RemoteKey;
use crate::event::AudioQuality;

pub struct PlayingStream {
    pub id: u32,
    pub key: RemoteKey,
    pub stats: AudioPlayoutStats,
    pub latency: Duration,
}

#[derive(Default)]
pub struct CallStats {
    frames: u64,
    lost: HashMap<u32, u64>,
    played: HashMap<u32, AudioPlayoutStats>,
}

impl CallStats {
    pub fn heard_frame(&mut self) {
        self.frames += 1;
    }

    pub fn restart(&mut self) {
        *self = Self::default();
    }

    pub fn sample(&mut self, session: &SessionStats, streams: &[PlayingStream]) -> AudioQuality {
        let mut voiced = 0;
        let mut concealed = 0;
        let mut delays = Vec::new();
        let mut played = HashMap::with_capacity(streams.len());
        for stream in streams {
            let before = self.played.get(&stream.id).copied().unwrap_or_default();
            played.insert(stream.id, stream.stats);
            let since =
                |of: fn(&AudioPlayoutStats) -> u64| of(&stream.stats).saturating_sub(of(&before));
            let silent = since(|stats| stats.silent_concealed_samples);
            let audible = since(|stats| stats.emitted_samples).saturating_sub(silent);
            voiced += audible;
            concealed += since(|stats| stats.concealed_samples).saturating_sub(silent);
            let waited = since(|stats| stats.jitter_buffer_delay_micros)
                .checked_div(since(|stats| stats.jitter_buffer_emitted_samples));
            if audible > 0
                && let Some(waited) = waited
                && let Some(transit) = transit(session, stream.key)
            {
                let latency = u64::try_from(stream.latency.as_micros()).unwrap_or(u64::MAX);
                delays.push(estimate_mouth_to_ear_micros(transit, waited, latency));
            }
        }
        self.played = played;
        delays.sort_unstable();
        let frames = std::mem::take(&mut self.frames);
        let lost = self.take_lost(session);
        AudioQuality {
            packet_loss: percent(lost, frames + lost),
            audio_dropouts: percent(concealed, voiced),
            audio_delay_ms: (!delays.is_empty()).then(|| delays[(delays.len() - 1) / 2] / 1_000),
            jitter_ms: mean_jitter(session),
        }
    }

    fn take_lost(&mut self, session: &SessionStats) -> u64 {
        let mut total = 0;
        let mut lost = HashMap::with_capacity(self.lost.len());
        for stream in &session.streams {
            if let SsrcKind::Audio(_) = stream.kind {
                let before = self.lost.get(&stream.ssrc).copied().unwrap_or(0);
                total += stream.frames_concealed.saturating_sub(before);
                lost.insert(stream.ssrc, stream.frames_concealed);
            }
        }
        self.lost = lost;
        total
    }
}

fn transit(session: &SessionStats, (peer, source): RemoteKey) -> Option<u64> {
    session
        .streams
        .iter()
        .find(|stream| stream.peer == peer && stream.kind == SsrcKind::Audio(source))
        .and_then(|stream| stream.transit_micros)
        .or((session.path_rtt_micros > 0).then_some(session.path_rtt_micros))
}

fn mean_jitter(session: &SessionStats) -> Option<u64> {
    let (count, total) = session
        .streams
        .iter()
        .filter(|stream| matches!(stream.kind, SsrcKind::Audio(_)))
        .fold((0, 0), |(count, total), stream| {
            (count + 1, total + stream.jitter_micros)
        });
    u64::checked_div(total, count).map(|mean| (mean + 500) / 1_000)
}

fn percent(part: u64, whole: u64) -> Option<f64> {
    (whole > 0).then(|| (part as f64 * 1_000.0 / whole as f64).round() / 10.0)
}

#[cfg(test)]
mod tests {
    use fluxer_voice_client_core::{AudioSource, RecvStreamStats};

    use super::*;
    use crate::signalling::peer;

    fn key(session: &str) -> RemoteKey {
        (peer("7", session).expect("a peer"), AudioSource::Microphone)
    }

    fn session(lost: u64, transit_micros: Option<u64>) -> SessionStats {
        let mut stats = SessionStats::default();
        stats.path_rtt_micros = 40_000;
        stats.streams.push(RecvStreamStats {
            peer: key("a").0,
            ssrc: 5,
            kind: SsrcKind::Audio(AudioSource::Microphone),
            packets_received: 0,
            packets_lost: 0,
            jitter_micros: 0,
            frames_received: 0,
            frames_concealed: lost,
            frames_dropped: 0,
            decrypt_failures: 0,
            av_offset_ms: None,
            transit_micros,
        });
        stats
    }

    fn playing(id: u32, session: &str, emitted: u64, concealed: u64) -> PlayingStream {
        PlayingStream {
            id,
            key: key(session),
            stats: AudioPlayoutStats {
                emitted_samples: emitted,
                concealed_samples: concealed + 1_000,
                silent_concealed_samples: 1_000,
                jitter_buffer_emitted_samples: emitted,
                jitter_buffer_delay_micros: emitted * 30_000,
                ..AudioPlayoutStats::default()
            },
            latency: Duration::from_millis(10),
        }
    }

    #[test]
    fn a_quiet_call_has_nothing_to_report() {
        let mut stats = CallStats::default();
        assert_eq!(
            stats.sample(&SessionStats::default(), &[]),
            AudioQuality::default()
        );
    }

    #[test]
    fn loss_and_dropouts_cover_only_the_last_second() {
        let mut stats = CallStats::default();
        for _ in 0..95 {
            stats.heard_frame();
        }
        let first = stats.sample(&session(5, None), &[playing(1, "a", 49_000, 2_400)]);
        assert_eq!(first.packet_loss, Some(5.0));
        assert_eq!(first.audio_dropouts, Some(5.0));
        for _ in 0..50 {
            stats.heard_frame();
        }
        let second = stats.sample(&session(5, None), &[playing(1, "a", 97_000, 2_400)]);
        assert_eq!(second.packet_loss, Some(0.0));
        assert_eq!(second.audio_dropouts, Some(0.0));
    }

    #[test]
    fn the_jitter_is_the_mean_of_all_voices() {
        let mut session = session(0, None);
        session.streams[0].jitter_micros = 4_000;
        let mut other = session.streams[0];
        other.jitter_micros = 9_000;
        session.streams.push(other);
        assert_eq!(
            CallStats::default().sample(&session, &[]).jitter_ms,
            Some(7)
        );
    }

    #[test]
    fn the_delay_is_the_middle_of_all_voices() {
        let mut stats = CallStats::default();
        let voices = [playing(1, "a", 48_000, 0), playing(2, "b", 48_000, 0)];
        let sample = stats.sample(&session(0, Some(20_000)), &voices);
        assert_eq!(sample.audio_delay_ms, Some(107));
        assert_eq!(
            stats.sample(&session(0, None), &voices).audio_delay_ms,
            None
        );
    }
}
