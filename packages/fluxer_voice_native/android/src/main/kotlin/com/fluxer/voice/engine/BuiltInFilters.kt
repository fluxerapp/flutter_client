package com.fluxer.voice.engine

import android.media.audiofx.AudioEffect
import android.media.audiofx.AutomaticGainControl
import android.media.audiofx.NoiseSuppressor

internal class BuiltInFilters {
    private var effects = emptyList<AudioEffect>()

    fun turnOff(session: Int) {
        release()
        if (session <= 0) {
            return
        }
        effects =
            listOfNotNull(
                create { if (NoiseSuppressor.isAvailable()) NoiseSuppressor.create(session) else null },
                create { if (AutomaticGainControl.isAvailable()) AutomaticGainControl.create(session) else null },
            )
        effects.forEach(::disable)
    }

    fun release() {
        effects.forEach(AudioEffect::release)
        effects = emptyList()
    }

    private fun create(effect: () -> AudioEffect?): AudioEffect? =
        try {
            effect()
        } catch (_: RuntimeException) {
            null
        }

    private fun disable(effect: AudioEffect) {
        try {
            effect.enabled = false
        } catch (_: IllegalStateException) {
        }
    }
}
