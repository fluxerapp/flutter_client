package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class FrameWatchTest {
    private var now = 10_000L
    private val watch = FrameWatch { now }

    @Test
    fun `the first frame may take longer than the ones after it`() {
        assertEquals(FrameWatch.FIRST_FRAME_MILLIS, watch.millisLeft())
        watch.frameEndsStall()
        assertEquals(FrameWatch.STALL_MILLIS, watch.millisLeft())
    }

    @Test
    fun `a capture that never delivers stalls`() {
        now += FrameWatch.FIRST_FRAME_MILLIS
        assertEquals(0, watch.millisLeft())
    }

    @Test
    fun `only the first frame after a stall ends it`() {
        assertFalse(watch.frameEndsStall())
        now += FrameWatch.STALL_MILLIS - 1
        assertEquals(1, watch.millisLeft())
        assertFalse(watch.frameEndsStall())
        now += FrameWatch.STALL_MILLIS
        assertEquals(0, watch.millisLeft())
        assertTrue(watch.frameEndsStall())
        assertFalse(watch.frameEndsStall())
    }
}
