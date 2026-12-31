package com.fluxer.voice.engine

import android.os.SystemClock

internal class EncoderRetries(
    private val now: () -> Long = SystemClock::elapsedRealtime,
    private val codecFailed: (VideoCodec) -> Unit,
) {
    private var failures = 0
    private var shortages = 0
    private var lastShortageAt = 0L
    private var retryAt = 0L

    val isWaiting: Boolean
        get() = now() < retryAt

    fun reset() {
        failures = 0
        shortages = 0
        retryAt = 0
    }

    fun failed(
        codec: VideoCodec,
        wasStable: Boolean,
        wasShort: Boolean = false,
    ) {
        retryAt = now() + DELAY_MILLIS
        if (wasShort) {
            countShortage(codec, wasStable)
            return
        }
        failures = if (wasStable) 1 else failures + 1
        if (failures == FAILURES_MAX) {
            codecFailed(codec)
        }
    }

    private fun countShortage(
        codec: VideoCodec,
        wasStable: Boolean,
    ) {
        val isNew = wasStable || now() - lastShortageAt > SHORTAGE_MILLIS
        shortages = if (isNew) 1 else shortages + 1
        lastShortageAt = now()
        if (shortages == SHORTAGES_MAX) {
            codecFailed(codec)
        }
    }

    companion object {
        const val DELAY_MILLIS = 1_000L
        const val SHORTAGES_MAX = 5
        private const val SHORTAGE_MILLIS = 5_000L
        private const val FAILURES_MAX = 3
    }
}
