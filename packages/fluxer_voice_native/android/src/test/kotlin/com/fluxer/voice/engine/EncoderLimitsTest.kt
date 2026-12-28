package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Test

class EncoderLimitsTest {
    private val open = EncoderLimits(maxLongEdge = 0, maxPixels = 0, maxFramerate = 0, bitrate = 0)

    @Test
    fun `keeps the source size without limits`() {
        assertEquals(VideoSize(1920, 1080), open.sizeFor(1920, 1080))
    }

    @Test
    fun `never scales up`() {
        assertEquals(VideoSize(640, 360), open.copy(maxLongEdge = 1920).sizeFor(640, 360))
    }

    @Test
    fun `fits a portrait screen by its long edge`() {
        assertEquals(VideoSize(590, 1280), open.copy(maxLongEdge = 1280).sizeFor(1080, 2340))
    }

    @Test
    fun `fits the pixel limit and stays even`() {
        assertEquals(
            VideoSize(1280, 720),
            open.copy(maxPixels = 1280L * 720).sizeFor(1920, 1080),
        )
    }

    @Test
    fun `takes the lower of two limits and ignores a missing one`() {
        val wanted = EncoderLimits(maxLongEdge = 1920, maxPixels = 0, maxFramerate = 60, bitrate = 0)
        val granted =
            EncoderLimits(maxLongEdge = 1280, maxPixels = 921_600, maxFramerate = 0, bitrate = 2_000)
        assertEquals(
            EncoderLimits(maxLongEdge = 1280, maxPixels = 921_600, maxFramerate = 60, bitrate = 2_000),
            wanted.limitedBy(granted),
        )
    }
}
