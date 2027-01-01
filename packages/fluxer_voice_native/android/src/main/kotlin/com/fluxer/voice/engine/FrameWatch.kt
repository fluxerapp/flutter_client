package com.fluxer.voice.engine

import android.os.SystemClock

internal class FrameWatch(
    private val now: () -> Long = SystemClock::uptimeMillis,
) {
    @Volatile private var dueAt = now() + FIRST_FRAME_MILLIS

    @Volatile private var stalled = false

    fun frameEndsStall(): Boolean {
        dueAt = now() + STALL_MILLIS
        if (!stalled) {
            return false
        }
        stalled = false
        return true
    }

    fun millisLeft(): Long {
        val left = (dueAt - now()).coerceAtLeast(0)
        stalled = left == 0L
        return left
    }

    companion object {
        const val STALL_MILLIS = 2_000L
        const val FIRST_FRAME_MILLIS = 4_000L
    }
}
