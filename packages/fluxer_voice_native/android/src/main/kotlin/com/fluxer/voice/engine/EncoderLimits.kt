package com.fluxer.voice.engine

import kotlin.math.max
import kotlin.math.min
import kotlin.math.sqrt

internal data class VideoSize(
    val width: Int,
    val height: Int,
)

internal data class EncoderLimits(
    val maxLongEdge: Int,
    val maxPixels: Long,
    val maxFramerate: Int,
    val bitrate: Int,
) {
    fun sizeFor(
        width: Int,
        height: Int,
    ): VideoSize {
        val edgeScale = if (maxLongEdge > 0) maxLongEdge.toDouble() / max(width, height) else 1.0
        val pixelScale =
            if (maxPixels > 0) sqrt(maxPixels.toDouble() / (width.toLong() * height)) else 1.0
        val scale = min(1.0, min(edgeScale, pixelScale))
        return VideoSize(even(width * scale), even(height * scale))
    }

    fun limitedBy(granted: EncoderLimits): EncoderLimits =
        EncoderLimits(
            maxLongEdge = lower(maxLongEdge, granted.maxLongEdge),
            maxPixels = lower(maxPixels, granted.maxPixels),
            maxFramerate = lower(maxFramerate, granted.maxFramerate),
            bitrate = lower(bitrate, granted.bitrate),
        )

    private fun even(value: Double): Int = max(ALIGNMENT, value.toInt() / ALIGNMENT * ALIGNMENT)

    private fun lower(
        wanted: Int,
        granted: Int,
    ): Int = lower(wanted.toLong(), granted.toLong()).toInt()

    private fun lower(
        wanted: Long,
        granted: Long,
    ): Long = if (wanted > 0 && granted > 0) min(wanted, granted) else max(wanted, granted)

    private companion object {
        const val ALIGNMENT = 2
    }
}
