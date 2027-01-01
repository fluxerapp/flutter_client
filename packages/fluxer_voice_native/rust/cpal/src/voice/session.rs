// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ptr::NonNull;

use block2::RcBlock;
use objc2::rc::Retained;
use objc2::runtime::{NSObjectProtocol, ProtocolObject};
use objc2_avf_audio::{
    AVAudioSession, AVAudioSessionMediaServicesWereResetNotification,
    AVAudioSessionRouteChangeNotification,
};
use objc2_foundation::{NSNotification, NSNotificationCenter, NSNotificationName};

use super::duplex;

pub fn has_input() -> bool {
    unsafe { AVAudioSession::sharedInstance().isInputAvailable() }
}

pub fn sample_rate() -> f64 {
    unsafe { AVAudioSession::sharedInstance().sampleRate() }
}

pub fn buffer_frames(rate: u32) -> u32 {
    let duration = unsafe { AVAudioSession::sharedInstance().IOBufferDuration() };
    (duration * f64::from(rate)) as u32
}

type Watched = (Option<&'static NSNotificationName>, fn());

pub struct SessionObserver(Vec<Retained<ProtocolObject<dyn NSObjectProtocol>>>);

unsafe impl Send for SessionObserver {}

impl SessionObserver {
    pub fn new() -> Self {
        let watched: [Watched; 2] = unsafe {
            [
                (
                    AVAudioSessionRouteChangeNotification,
                    duplex::route_changed as fn(),
                ),
                (
                    AVAudioSessionMediaServicesWereResetNotification,
                    duplex::services_reset,
                ),
            ]
        };
        let center = NSNotificationCenter::defaultCenter();
        Self(
            watched
                .into_iter()
                .filter_map(|(name, changed)| {
                    let block = RcBlock::new(move |_: NonNull<NSNotification>| changed());
                    name.map(|name| unsafe {
                        center.addObserverForName_object_queue_usingBlock(
                            Some(name),
                            None,
                            None,
                            &block,
                        )
                    })
                })
                .collect(),
        )
    }
}

impl Drop for SessionObserver {
    fn drop(&mut self) {
        let center = NSNotificationCenter::defaultCenter();
        for observer in &self.0 {
            unsafe { center.removeObserver(observer.as_ref()) };
        }
    }
}
