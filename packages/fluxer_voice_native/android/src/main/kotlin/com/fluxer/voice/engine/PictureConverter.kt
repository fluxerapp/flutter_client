package com.fluxer.voice.engine

import java.nio.ByteBuffer

internal const val BYTES_PER_PIXEL = 4

private const val LUMA_GAIN = 298
private const val LUMA_FLOOR = 16
private const val CHROMA_CENTRE = 128
private const val OPAQUE: Byte = -1

internal class Plane(
    private val data: ByteBuffer,
    private val stride: Int,
) {
    fun at(
        column: Int,
        row: Int,
    ): Int = data.get(row * stride + column).toInt() and 0xFF
}

internal fun rgbaOf(
    size: VideoSize,
    y: Plane,
    u: Plane,
    v: Plane,
): ByteArray {
    val pixels = ByteArray(size.width * size.height * BYTES_PER_PIXEL)
    var next = 0
    for (row in 0 until size.height) {
        for (column in 0 until size.width) {
            val luma = LUMA_GAIN * (y.at(column, row) - LUMA_FLOOR)
            val blue = u.at(column / 2, row / 2) - CHROMA_CENTRE
            val red = v.at(column / 2, row / 2) - CHROMA_CENTRE
            pixels[next++] = level(luma + 409 * red)
            pixels[next++] = level(luma - 100 * blue - 208 * red)
            pixels[next++] = level(luma + 516 * blue)
            pixels[next++] = OPAQUE
        }
    }
    return pixels
}

private fun level(value: Int): Byte = ((value + 128) shr 8).coerceIn(0, 255).toByte()

internal fun snapshotSize(
    width: Int,
    height: Int,
    maxLongEdge: Int,
): VideoSize = EncoderLimits(maxLongEdge, maxPixels = 0, maxFramerate = 0, bitrate = 0).sizeFor(width, height)
