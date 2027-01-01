package com.fluxer.voice.engine

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.media.AudioPlaybackConfiguration
import android.media.audiofx.AcousticEchoCanceler
import android.os.Build
import android.os.Handler
import android.os.Looper

internal class MicrophoneGuard(
    context: Context,
    private val hold: (Boolean) -> Unit,
) {
    private val audio = context.getSystemService(AudioManager::class.java)
    private val handler = Handler(Looper.getMainLooper())
    private val release = Runnable { hold(false) }
    private val filters = BuiltInFilters()
    private var canceller: AcousticEchoCanceler? = null
    private var watching = false

    private val playback =
        object : AudioManager.AudioPlaybackCallback() {
            override fun onPlaybackConfigChanged(configs: List<AudioPlaybackConfiguration>) = follow(configs)
        }

    fun opened(
        session: Int,
        cancelsEcho: Boolean,
    ) {
        closeEffects()
        canceller = if (session > 0) create(session) else null
        var cancels = canceller.enable(cancelsEcho)
        filters.turnOff(session)
        if (cancels) {
            cancels = canceller.isEnabled() || canceller.enable(true)
        }
        watch(cancelsEcho && !cancels)
    }

    fun closed() {
        closeEffects()
        watch(false)
    }

    private fun create(session: Int): AcousticEchoCanceler? =
        try {
            if (AcousticEchoCanceler.isAvailable()) AcousticEchoCanceler.create(session) else null
        } catch (_: RuntimeException) {
            null
        }

    private fun AcousticEchoCanceler?.enable(enabled: Boolean): Boolean {
        val effect = this ?: return false
        return try {
            effect.enabled = enabled
            effect.enabled
        } catch (_: IllegalStateException) {
            false
        }
    }

    private fun AcousticEchoCanceler?.isEnabled(): Boolean =
        try {
            this?.enabled == true
        } catch (_: IllegalStateException) {
            false
        }

    private fun closeEffects() {
        filters.release()
        canceller?.release()
        canceller = null
    }

    private fun watch(wanted: Boolean) {
        if (wanted == watching) {
            return
        }
        watching = wanted
        if (wanted) {
            audio.registerAudioPlaybackCallback(playback, handler)
            follow(audio.activePlaybackConfigurations)
        } else {
            audio.unregisterAudioPlaybackCallback(playback)
            handler.removeCallbacks(release)
            hold(false)
        }
    }

    private fun follow(configs: List<AudioPlaybackConfiguration>) {
        if (!watching) {
            return
        }
        handler.removeCallbacks(release)
        if (configs.any(::isScreenReader) && !usesHeadset()) {
            hold(true)
        } else {
            handler.postDelayed(release, ECHO_TAIL_MILLIS)
        }
    }

    private fun isScreenReader(config: AudioPlaybackConfiguration): Boolean =
        config.audioAttributes.usage == AudioAttributes.USAGE_ASSISTANCE_ACCESSIBILITY

    private fun usesHeadset(): Boolean =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            audio.communicationDevice?.type?.let { it !in OPEN_DEVICES } == true
        } else {
            @Suppress("DEPRECATION")
            audio.isBluetoothScoOn || audio.isWiredHeadsetOn && !audio.isSpeakerphoneOn
        }

    private companion object {
        const val ECHO_TAIL_MILLIS = 250L
        val OPEN_DEVICES =
            setOf(AudioDeviceInfo.TYPE_BUILTIN_SPEAKER, AudioDeviceInfo.TYPE_BUILTIN_EARPIECE)
    }
}
