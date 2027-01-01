// SPDX-License-Identifier: AGPL-3.0-or-later

use base64::Engine;
use base64::engine::general_purpose::STANDARD;
use fluxer_voice_dave::identity::validate_static_client_session_id;
use fluxer_voice_dave::sys::safe::{SignatureKey, max_supported_protocol_version};
use scrypt::{Params, scrypt};
use zeroize::Zeroizing;

use crate::command::SavedIdentity;
use crate::media::displayable_code;

const FINGERPRINT_VERSION: u16 = 1;
const FINGERPRINT_BYTES: usize = 64;
const FINGERPRINT_SALT: [u8; 16] = [
    0x24, 0xca, 0xb1, 0x7a, 0x7a, 0xf8, 0xec, 0x2b, 0x82, 0xb4, 0x12, 0xb9, 0x2d, 0xab, 0x19, 0x2e,
];
const SCRYPT_LOG_N: u8 = 14;
const SCRYPT_R: u32 = 8;
const SCRYPT_P: u32 = 2;
const VERIFICATION_CODE_GROUPS: usize = 9;

pub struct CallIdentity {
    private_key: Zeroizing<Vec<u8>>,
    pub public_key: String,
    pub signature: Option<String>,
}

impl CallIdentity {
    pub fn new(saved: Option<&SavedIdentity>) -> Option<Self> {
        saved.and_then(Self::saved).or_else(Self::temporary)
    }

    fn saved(saved: &SavedIdentity) -> Option<Self> {
        validate_static_client_session_id(&saved.session_id).ok()?;
        let private_key = Zeroizing::new(STANDARD.decode(saved.private_key.as_bytes()).ok()?);
        let key = SignatureKey::import(max_supported_protocol_version(), &private_key)?;
        Some(Self {
            private_key,
            public_key: STANDARD.encode(key.public_key()?),
            signature: Some(STANDARD.encode(key.self_sign(&saved.session_id)?)),
        })
    }

    fn temporary() -> Option<Self> {
        let key = SignatureKey::generate(max_supported_protocol_version())?;
        Some(Self {
            private_key: Zeroizing::new(key.export()?),
            public_key: STANDARD.encode(key.public_key()?),
            signature: None,
        })
    }

    pub fn key(&self) -> Option<SignatureKey> {
        SignatureKey::import(max_supported_protocol_version(), &self.private_key)
    }
}

fn fingerprint(user_id: &str, public_key: &str) -> Option<Vec<u8>> {
    let user_id: u64 = user_id.parse().ok()?;
    let public_key = STANDARD.decode(public_key).ok()?;
    if public_key.is_empty() {
        return None;
    }
    Some(
        [
            &FINGERPRINT_VERSION.to_be_bytes()[..],
            &public_key,
            &user_id.to_be_bytes(),
        ]
        .concat(),
    )
}

pub fn verification_code(local: (&str, &str), peer: (&str, &str)) -> Option<String> {
    let mut sides = [fingerprint(local.0, local.1)?, fingerprint(peer.0, peer.1)?];
    sides.sort_unstable();
    let params = Params::new(SCRYPT_LOG_N, SCRYPT_R, SCRYPT_P).ok()?;
    let mut output = [0_u8; FINGERPRINT_BYTES];
    scrypt(&sides.concat(), &FINGERPRINT_SALT, &params, &mut output).ok()?;
    displayable_code(&output, VERIFICATION_CODE_GROUPS)
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;

    pub(crate) const DEVICE: &str = "0190a5c6-7b1e-8f00-8000-000000000001";

    #[test]
    fn both_sides_see_the_code_the_web_app_shows() {
        let alice = ("1001", STANDARD.encode([7_u8; 2_017]));
        let bob = ("18446744073709551615", STANDARD.encode([9_u8; 2_017]));
        let code = verification_code((alice.0, &alice.1), (bob.0, &bob.1));
        assert_eq!(
            code.as_deref(),
            Some("93432 85946 97900 52712 41001 66109 19169 06403 66287")
        );
        assert_eq!(
            code,
            verification_code((bob.0, &bob.1), (alice.0, &alice.1))
        );
        assert_eq!(verification_code(("1", ""), (bob.0, &bob.1)), None);
        assert_eq!(verification_code(("x", &alice.1), (bob.0, &bob.1)), None);
    }

    pub(crate) fn device_key(seed: u8) -> Vec<u8> {
        [
            &[seed; 32][..],
            &[0x30, 0x31, 0x02, 0x01, 0x01, 0x04, 0x20],
            &[seed; 32],
            &[
                0xa0, 0x0a, 0x06, 0x08, 0x2a, 0x86, 0x48, 0xce, 0x3d, 0x03, 0x01, 0x07,
            ],
        ]
        .concat()
    }

    fn saved(private_key: &[u8], session_id: &str) -> CallIdentity {
        CallIdentity::new(Some(&SavedIdentity {
            private_key: Zeroizing::new(STANDARD.encode(private_key)),
            session_id: session_id.to_owned(),
        }))
        .expect("an identity")
    }

    #[test]
    fn a_saved_identity_is_the_same_in_every_call() {
        let first = saved(&device_key(1), DEVICE);
        let second = saved(&device_key(1), DEVICE);
        assert_eq!(first.public_key, second.public_key);
        assert!(first.signature.is_some());
        assert_ne!(first.public_key, saved(&device_key(2), DEVICE).public_key);
    }

    #[test]
    fn a_call_without_a_usable_saved_identity_gets_its_own() {
        let first = CallIdentity::new(None).expect("an identity");
        let second = CallIdentity::new(None).expect("an identity");
        assert_ne!(first.public_key, second.public_key);
        assert!(first.key().is_some());
        for broken in [
            saved(&[1; 4], DEVICE),
            saved(&device_key(1), "not-a-session"),
        ] {
            assert_eq!(broken.signature, None);
            assert!(!broken.public_key.is_empty());
        }
    }
}
