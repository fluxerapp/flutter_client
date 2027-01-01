package com.fluxer.voice.engine

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import java.nio.ByteBuffer

class BitstreamTest {
    private fun unit(vararg bytes: Int): ByteBuffer = ByteBuffer.wrap(bytes.map(Int::toByte).toByteArray())

    private fun bytes(vararg bytes: Int) = bytes.map(Int::toByte).toByteArray()

    @Test
    fun `parameters are sent in the form the codec puts before a keyframe`() {
        val header = bytes(0, 0, 0, 1, 0x67)
        assertArrayEquals(header, Bitstream.parameters(VideoCodec.H264, header))
        assertArrayEquals(
            bytes(0x0A, 0x01),
            Bitstream.parameters(VideoCodec.AV1, bytes(0x81, 0x05, 0x0C, 0x00, 0x0A, 0x01)),
        )
        assertNull(Bitstream.parameters(VideoCodec.AV1, bytes(0x81, 0x05, 0x0C, 0x00)))
        assertNull(Bitstream.parameters(VideoCodec.VP8, header))
    }

    @Test
    fun `an AV1 unit knows whether it has a sequence header`() {
        assertTrue(Bitstream.hasSequenceHeader(unit(0x0A, 0x00)))
        assertTrue(Bitstream.hasSequenceHeader(unit(0x12, 0x00, 0x0A, 0x00)))
        assertFalse(Bitstream.hasSequenceHeader(unit(0x12, 0x00, 0x32, 0x00)))
        assertFalse(Bitstream.hasSequenceHeader(unit(0x12)))
    }

    @Test
    fun `only an H264 picture nothing refers to can be dropped`() {
        assertTrue(Bitstream.isDroppableH264(unit(0, 0, 0, 1, 0x01, 0x9A)))
        assertFalse(Bitstream.isDroppableH264(unit(0, 0, 0, 1, 0x41, 0x9A)))
        assertTrue(Bitstream.isDroppableH264(unit(0, 0, 0, 1, 0x06, 0x05, 0, 0, 1, 0x01, 0x9A)))
        assertFalse(Bitstream.isDroppableH264(unit(0, 0, 0, 1, 0x67, 0x42)))
    }
}
