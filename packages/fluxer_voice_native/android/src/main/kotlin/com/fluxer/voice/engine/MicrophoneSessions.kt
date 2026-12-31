package com.fluxer.voice.engine

internal class MicrophoneSessions {
    private val listeners = linkedSetOf<(Int) -> Unit>()
    private var current = NONE

    fun add(listener: (Int) -> Unit) {
        if (listeners.add(listener)) {
            listener(current)
        }
    }

    fun remove(listener: (Int) -> Unit) {
        listeners.remove(listener)
    }

    fun opened(session: Int) = change(session.coerceAtLeast(NONE))

    fun closed() = change(NONE)

    private fun change(session: Int) {
        if (session != current) {
            current = session
            listeners.toList().forEach { it(session) }
        }
    }

    private companion object {
        const val NONE = 0
    }
}
