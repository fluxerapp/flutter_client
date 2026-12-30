package com.fluxer.voice.engine

import android.os.SystemClock

internal class EncoderRetries(
    private val now: () -> Long = SystemClock::elapsedRealtime,
    private val codecFailed: (VideoCodec) -> Unit,
) {
    private var failures = 0
    private var retryAt = 0L

    val isWaiting: Boolean
        get() = now() < retryAt

    fun reset() {
        failures = 0
        retryAt = 0
    }

    fun failed(
        codec: VideoCodec,
        wasStable: Boolean,
    ) {
        failures = if (wasStable) 1 else failures + 1
        retryAt = now() + DELAY_MILLIS
        if (failures == FAILURES_MAX) {
            codecFailed(codec)
        }
    }

    companion object {
        const val DELAY_MILLIS = 1_000L
        private const val FAILURES_MAX = 3
    }
}
