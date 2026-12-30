package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class EncoderRetriesTest {
    private var now = 10_000L
    private val given = mutableListOf<VideoCodec>()
    private val retries = EncoderRetries({ now }, given::add)

    @Test
    fun `an encoder is retried after a pause`() {
        assertFalse(retries.isWaiting)
        retries.failed(VideoCodec.H265, wasStable = false)
        assertTrue(retries.isWaiting)
        now += EncoderRetries.DELAY_MILLIS
        assertFalse(retries.isWaiting)
    }

    @Test
    fun `a codec is given up after three failures in a row`() {
        repeat(2) { retries.failed(VideoCodec.H265, wasStable = false) }
        assertEquals(emptyList<VideoCodec>(), given)
        repeat(2) { retries.failed(VideoCodec.H265, wasStable = false) }
        assertEquals(listOf(VideoCodec.H265), given)
    }

    @Test
    fun `failures of an encoder that worked in between do not add up`() {
        repeat(5) { retries.failed(VideoCodec.H264, wasStable = true) }
        assertEquals(emptyList<VideoCodec>(), given)
    }

    @Test
    fun `a new codec starts over at once`() {
        repeat(2) { retries.failed(VideoCodec.AV1, wasStable = false) }
        retries.reset()
        assertFalse(retries.isWaiting)
        retries.failed(VideoCodec.H264, wasStable = false)
        assertEquals(emptyList<VideoCodec>(), given)
    }
}
