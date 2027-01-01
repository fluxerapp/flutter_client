package com.fluxer.voice.engine

import java.util.concurrent.atomic.AtomicInteger

internal class DisplayGrid {
    private val views = AtomicInteger()

    fun enter() {
        views.incrementAndGet()
    }

    fun leave() {
        views.decrementAndGet()
    }

    fun delayAt(uptimeMillis: Long): Long =
        if (views.get() > 1) next(uptimeMillis) - uptimeMillis else 0

    companion object {
        private const val SLOTS = 3L
        private const val SPAN_MILLIS = 50L

        fun next(uptimeMillis: Long): Long =
            (uptimeMillis * SLOTS / SPAN_MILLIS + 1) * SPAN_MILLIS / SLOTS
    }
}
