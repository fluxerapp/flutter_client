package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Test

class LayerControlTest {
    private val limits = EncoderLimits(maxLongEdge = 1920, maxPixels = 0, maxFramerate = 60, bitrate = 2_000_000)

    private fun control(
        scale: Double = 1.0,
        maxShortEdge: Int = 0,
    ) = LayerControl(
        layer = 0,
        codec = VideoCodec.H264,
        encoder = EncoderPreference.HARDWARE,
        scale = scale,
        limits = limits,
        maxShortEdge = maxShortEdge,
        active = true,
        keyframe = false,
    )

    @Test
    fun `a lower layer is a fraction of the top one`() {
        val format = control(scale = 0.25).formatFor(1920, 1080, limits)
        assertEquals(VideoSize(480, 270), format.size)
        assertEquals(60, format.framerate)
        assertEquals(EncoderPreference.HARDWARE, format.encoder)
    }

    @Test
    fun `a step down lowers the short edge of either orientation`() {
        val stepped = control(maxShortEdge = 720)
        assertEquals(VideoSize(1280, 720), stepped.formatFor(1920, 1080, limits).size)
        assertEquals(VideoSize(720, 1280), stepped.formatFor(1080, 1920, limits).size)
    }

    @Test
    fun `a missing frame rate falls back to the default`() {
        assertEquals(30, control().formatFor(1280, 720, limits.copy(maxFramerate = 0)).framerate)
    }
}
