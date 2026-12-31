package com.fluxer.voice.engine

import android.media.MediaCodec
import android.os.SystemClock

internal class CodecChoice(
    private val now: () -> Long = SystemClock::elapsedRealtime,
) {
    private val broken = mutableSetOf<String>()
    private val busyUntil = mutableMapOf<String, Long>()

    fun <T> among(
        codecs: List<T>,
        name: (T) -> String,
    ): List<T> {
        val working = codecs.filterNot { name(it) in broken }
        return working.filterNot { isBusy(name(it)) }.ifEmpty { working }
    }

    fun markBroken(name: String) {
        broken.add(name)
    }

    fun markBusy(
        name: String,
        worked: Boolean = false,
    ) {
        val rest = if (worked || name !in busyUntil) REST_MILLIS else LONG_REST_MILLIS
        busyUntil[name] = now() + rest
    }

    fun forgiveBroken() = broken.clear()

    private fun isBusy(name: String): Boolean = now() < (busyUntil[name] ?: 0)

    companion object {
        const val REST_MILLIS = 30_000L
        const val LONG_REST_MILLIS = 60_000L
    }
}

internal fun isShortage(error: Exception): Boolean =
    error is MediaCodec.CodecException &&
        (
            error.errorCode == MediaCodec.CodecException.ERROR_INSUFFICIENT_RESOURCE ||
                error.errorCode == MediaCodec.CodecException.ERROR_RECLAIMED
        )
