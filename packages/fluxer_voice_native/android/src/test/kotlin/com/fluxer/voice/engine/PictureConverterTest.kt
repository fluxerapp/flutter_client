package com.fluxer.voice.engine

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Test
import java.nio.ByteBuffer

class PictureConverterTest {
    private fun plane(
        stride: Int,
        vararg values: Int,
    ) = Plane(ByteBuffer.wrap(ByteArray(values.size) { values[it].toByte() }), stride)

    private fun colourOf(
        y: Int,
        u: Int,
        v: Int,
    ): List<Int> =
        rgbaOf(VideoSize(1, 1), plane(1, y), plane(1, u), plane(1, v)).map { it.toInt() and 0xFF }

    @Test
    fun `converts video colours`() {
        assertEquals(listOf(0, 0, 0, 255), colourOf(16, 128, 128))
        assertEquals(listOf(255, 255, 255, 255), colourOf(235, 128, 128))
        assertEquals(listOf(255, 0, 0, 255), colourOf(81, 90, 240))
        assertEquals(listOf(0, 255, 1, 255), colourOf(145, 54, 34))
        assertEquals(listOf(0, 0, 255, 255), colourOf(41, 240, 110))
    }

    @Test
    fun `skips the padding at the end of a row`() {
        val padded =
            rgbaOf(
                VideoSize(2, 2),
                y = plane(3, 16, 235, 99, 235, 16, 99),
                u = plane(2, 128, 99),
                v = plane(2, 128, 99),
            )
        val black = byteArrayOf(0, 0, 0, -1)
        val white = byteArrayOf(-1, -1, -1, -1)
        assertArrayEquals(black + white + white + black, padded)
    }

    @Test
    fun `limits the long edge`() {
        assertEquals(VideoSize(640, 360), snapshotSize(3840, 2160, 640))
        assertEquals(VideoSize(320, 200), snapshotSize(320, 200, 640))
    }
}
