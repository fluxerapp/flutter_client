package com.fluxer.voice.engine

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class RedrawPaceTest {
    private var now = 10_000L
    private val pace = RedrawPace { now }

    @Test
    fun `a moving screen draws by itself`() {
        assertFalse(pace.take(sinceOutputMillis = RedrawPace.MOVING_MILLIS - 1))
        assertTrue(pace.take(sinceOutputMillis = RedrawPace.MOVING_MILLIS))
    }

    @Test
    fun `a still screen is not drawn again too often`() {
        assertTrue(pace.take(sinceOutputMillis = 5_000))
        now += RedrawPace.INTERVAL_MILLIS - 1
        assertFalse(pace.take(sinceOutputMillis = 5_000))
        now += 1
        assertTrue(pace.take(sinceOutputMillis = 5_000))
    }
}
