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
        maxShortEdge: Int = 0,
        scale: Double = 1.0,
    ): VideoSize {
        val pixelScale =
            if (maxPixels > 0) sqrt(maxPixels.toDouble() / (width.toLong() * height)) else 1.0
        val fitted =
            minOf(
                1.0,
                edgeScale(maxLongEdge, max(width, height)),
                edgeScale(maxShortEdge, min(width, height)),
                pixelScale,
            ) * scale
        return VideoSize(even(width * fitted), even(height * fitted))
    }

    fun limitedBy(granted: EncoderLimits): EncoderLimits =
        EncoderLimits(
            maxLongEdge = lower(maxLongEdge, granted.maxLongEdge),
            maxPixels = lower(maxPixels, granted.maxPixels),
            maxFramerate = lower(maxFramerate, granted.maxFramerate),
            bitrate = lower(bitrate, granted.bitrate),
        )

    private fun edgeScale(
        limit: Int,
        edge: Int,
    ): Double = if (limit > 0) limit.toDouble() / edge else 1.0

    private fun even(value: Double): Int = max(SIZE_MIN, value.toInt() / ALIGNMENT * ALIGNMENT)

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
        const val SIZE_MIN = 16
    }
}
