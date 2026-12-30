package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Test

class VideoCodecTest {
    @Test
    fun `a codec only gets a frame rate its level can carry`() {
        assertEquals(120, VideoCodec.H264.maxFramerate(VideoSize(1920, 1080)))
        assertEquals(60, VideoCodec.H264.maxFramerate(VideoSize(3840, 2160)))
        assertEquals(120, VideoCodec.H265.maxFramerate(VideoSize(3840, 2160)))
        assertEquals(30, VideoCodec.H265.maxFramerate(VideoSize(7680, 4320)))
    }

    @Test
    fun `an unknown codec id is refused`() {
        assertEquals(VideoCodec.AV1, VideoCodec.of(5))
        assertEquals(null, VideoCodec.of(0))
    }
}
