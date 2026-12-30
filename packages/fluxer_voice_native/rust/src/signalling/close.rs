// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_protocol::signalling::VoiceCloseCode;

use crate::event::CloseReason;

const GONE_REASONS: [&str; 5] = [
    "node_full",
    "outbound_encoding_failed",
    "voice_server_draining",
    "voice_server_unavailable",
    "voice_ssrc_clash",
];

pub fn resumable(code: u16, reason: &str) -> bool {
    const RESUMABLE: [u16; 3] = [
        VoiceCloseCode::SessionTimeout as u16,
        VoiceCloseCode::WebrtcCrashed as u16,
        VoiceCloseCode::VoiceServerCrashed as u16,
    ];
    (!(4_000..5_000).contains(&code) || RESUMABLE.contains(&code))
        && !GONE_REASONS.contains(&reason)
}

pub fn needs_grant(code: u16) -> bool {
    const REFUSED: [u16; 4] = [
        VoiceCloseCode::NotAuthenticated as u16,
        VoiceCloseCode::AuthenticationFailed as u16,
        VoiceCloseCode::AlreadyAuthenticated as u16,
        VoiceCloseCode::ServerNotFound as u16,
    ];
    REFUSED.contains(&code)
}

pub fn close_reason(code: u16, reason: &str) -> CloseReason {
    const DISCONNECTED: u16 = VoiceCloseCode::Disconnected as u16;
    const DAVE_REQUIRED: u16 = VoiceCloseCode::DaveRequired as u16;
    const DISCONNECTED_ALL: u16 = VoiceCloseCode::DisconnectedAll as u16;
    const RATE_LIMITED: u16 = VoiceCloseCode::RateLimited as u16;
    match code {
        DISCONNECTED => match reason {
            "over_limit" => CloseReason::OverLimit,
            "session_expired" => CloseReason::SessionExpired,
            "media_unreachable" => CloseReason::MediaUnreachable,
            "ingress_full" => CloseReason::IngressFull,
            "qos_limit" => CloseReason::QosLimit,
            "direct_unavailable" => CloseReason::DirectUnavailable,
            "direct_required" => CloseReason::DirectRequired,
            _ => CloseReason::Removed,
        },
        DAVE_REQUIRED => CloseReason::EncryptionUnsupported,
        DISCONNECTED_ALL => CloseReason::CallEnded,
        RATE_LIMITED => CloseReason::RateLimited,
        4_001..=4_005 | 4_011 | 4_012 | 4_016 | 4_020 => CloseReason::Rejected,
        _ => CloseReason::Rejoin,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn only_timeouts_crashes_and_plain_drops_resume() {
        assert!(resumable(1006, ""));
        assert!(resumable(4009, "session_timeout"));
        assert!(resumable(4015, "media_admission_failed"));
        assert!(!resumable(4015, "voice_server_draining"));
        assert!(!resumable(4014, ""));
        assert!(!resumable(4006, ""));
    }

    #[test]
    fn only_a_refused_token_asks_for_a_new_one() {
        assert!(needs_grant(4004));
        assert!(needs_grant(4011));
        assert!(!needs_grant(4002));
        assert!(!needs_grant(4020));
    }

    #[test]
    fn close_reasons_follow_the_code_and_text() {
        assert_eq!(close_reason(4014, ""), CloseReason::Removed);
        assert_eq!(close_reason(4014, "over_limit"), CloseReason::OverLimit);
        assert_eq!(
            close_reason(4014, "direct_required"),
            CloseReason::DirectRequired
        );
        assert_eq!(
            close_reason(4022, "call_terminated"),
            CloseReason::CallEnded
        );
        assert_eq!(close_reason(4006, "room_full"), CloseReason::Rejoin);
        assert_eq!(close_reason(4004, ""), CloseReason::Rejected);
    }
}
