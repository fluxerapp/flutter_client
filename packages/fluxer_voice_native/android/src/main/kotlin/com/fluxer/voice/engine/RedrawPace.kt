package com.fluxer.voice.engine

import android.os.SystemClock

internal class RedrawPace(
    private val now: () -> Long = SystemClock::uptimeMillis,
) {
    private var lastAt: Long? = null

    fun take(sinceOutputMillis: Long): Boolean {
        val at = now()
        val isTooSoon = lastAt?.let { at - it < INTERVAL_MILLIS } == true
        if (isTooSoon || sinceOutputMillis < MOVING_MILLIS) {
            return false
        }
        lastAt = at
        return true
    }

    companion object {
        const val INTERVAL_MILLIS = 500L
        const val MOVING_MILLIS = 100L
    }
}
