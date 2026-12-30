package com.fluxer.voice.engine

import android.media.MediaFormat

internal enum class VideoCodec(
    val id: Int,
    val mime: String,
) {
    VP8(1, MediaFormat.MIMETYPE_VIDEO_VP8),
    VP9(2, MediaFormat.MIMETYPE_VIDEO_VP9),
    H264(3, MediaFormat.MIMETYPE_VIDEO_AVC),
    H265(4, MediaFormat.MIMETYPE_VIDEO_HEVC),
    AV1(5, "video/av01"),
    ;

    fun maxFramerate(size: VideoSize): Int {
        val fitting =
            when (this) {
                H264, VP8 -> MACROBLOCK_RATE_MAX / (blocks(size.width) * blocks(size.height))
                H265, VP9, AV1 -> SAMPLE_RATE_MAX / (size.width.toLong() * size.height)
            }
        return FRAMERATE_STEPS.firstOrNull { it <= fitting } ?: FRAMERATE_STEPS.last()
    }

    companion object {
        private const val MACROBLOCK_RATE_MAX = 2_073_600L
        private const val SAMPLE_RATE_MAX = 1_069_547_520L
        private const val MACROBLOCK_EDGE = 16
        private val FRAMERATE_STEPS = listOf(120, 60, 30, 15)

        fun of(id: Int): VideoCodec? = entries.firstOrNull { it.id == id }

        private fun blocks(edge: Int): Long = ((edge + MACROBLOCK_EDGE - 1) / MACROBLOCK_EDGE).toLong()
    }
}
