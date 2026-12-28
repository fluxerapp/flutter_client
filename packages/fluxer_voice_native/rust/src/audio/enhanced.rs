// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;

use fluxer_voice_client_core::dsp::{CaptureChain, DspError, NsMode};

#[derive(Debug)]
pub enum EnhancedStatus {}

pub struct NoiseControl;

impl NoiseControl {
    pub fn apply(&mut self, chain: &mut CaptureChain, mode: NsMode) -> Result<(), DspError> {
        chain.set_noise_mode(mode)
    }

    pub fn enhanced(&self) -> Option<&Arc<EnhancedStatus>> {
        None
    }
}
