package com.fluxer.voice.engine

import android.media.MediaCodecInfo.CodecProfileLevel
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class AvcProfileTest {
    private val baseline = AvcProfile(CodecProfileLevel.AVCProfileBaseline, CodecProfileLevel.AVCLevel52)
    private val high = AvcProfile(CodecProfileLevel.AVCProfileHigh, CodecProfileLevel.AVCLevel52)
    private val constrained =
        AvcProfile(CodecProfileLevel.AVCProfileConstrainedHigh, CodecProfileLevel.AVCLevel4)

    private fun choose(
        listed: List<AvcProfile>,
        size: VideoSize = VideoSize(1280, 720),
        framerate: Int = 30,
        bitrate: Int = 2_500_000,
    ) = AvcProfile.choose(listed, size, framerate, bitrate)

    @Test
    fun `constrained high wins and high is the second choice`() {
        assertEquals(constrained.profile, choose(listOf(baseline, high, constrained))?.profile)
        assertEquals(high.profile, choose(listOf(baseline, high))?.profile)
        assertNull(choose(listOf(baseline)))
        assertNull(choose(emptyList()))
    }

    @Test
    fun `the level follows size frame rate and bitrate`() {
        val listed = listOf(high)
        assertEquals(CodecProfileLevel.AVCLevel31, choose(listed)?.level)
        assertEquals(CodecProfileLevel.AVCLevel32, choose(listed, framerate = 60)?.level)
        assertEquals(CodecProfileLevel.AVCLevel4, choose(listed, VideoSize(1920, 1080))?.level)
        assertEquals(CodecProfileLevel.AVCLevel42, choose(listed, VideoSize(1080, 1920), 60)?.level)
        assertEquals(CodecProfileLevel.AVCLevel41, choose(listed, bitrate = 40_000_000)?.level)
        assertNull(choose(listed, VideoSize(7680, 4320)))
    }

    @Test
    fun `a profile that cannot reach the level is passed over`() {
        val size = VideoSize(1920, 1080)
        assertEquals(high.profile, choose(listOf(constrained, high), size, 60)?.profile)
        assertNull(choose(listOf(constrained), size, 60))
    }
}
