package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Test

class MicrophoneSessionsTest {
    private val sessions = MicrophoneSessions()
    private val seen = mutableListOf<Int>()
    private val listener: (Int) -> Unit = { seen += it }

    @Test
    fun `changes are reported once`() {
        sessions.add(listener)
        sessions.opened(41)
        sessions.opened(41)
        sessions.closed()
        sessions.closed()
        assertEquals(listOf(0, 41, 0), seen)
    }

    @Test
    fun `a listener that comes later learns the open session`() {
        sessions.opened(41)
        sessions.add(listener)
        assertEquals(listOf(41), seen)
    }

    @Test
    fun `an unknown session counts as none`() {
        sessions.add(listener)
        sessions.opened(-1)
        assertEquals(listOf(0), seen)
    }

    @Test
    fun `a removed listener hears nothing more`() {
        sessions.add(listener)
        sessions.remove(listener)
        sessions.opened(41)
        assertEquals(listOf(0), seen)
    }
}
