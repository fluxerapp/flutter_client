package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Test

class CaptureAreaTest {
    private val portrait = VideoSize(1080, 2400)
    private val landscape = VideoSize(2400, 1080)
    private val area = CaptureArea()

    @Test
    fun `the display counts until an app reports its own size`() {
        assertEquals(portrait, area.sizeOn(portrait))
        area.report(1080, 1200)
        assertEquals(portrait, area.sizeOn(portrait))
        area.settle(portrait)
        assertEquals(VideoSize(1080, 1200), area.sizeOn(portrait))
    }

    @Test
    fun `content that fills the display turns with it`() {
        area.report(1080, 2400)
        area.settle(portrait)
        assertEquals(landscape, area.sizeOn(landscape))
    }

    @Test
    fun `an empty size falls back to the display`() {
        area.report(1080, 1200)
        area.settle(portrait)
        area.report(0, 0)
        area.settle(portrait)
        assertEquals(portrait, area.sizeOn(portrait))
    }
}
