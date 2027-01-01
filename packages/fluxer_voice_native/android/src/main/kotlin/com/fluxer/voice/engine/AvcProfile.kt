package com.fluxer.voice.engine

import android.media.MediaCodecInfo.CodecProfileLevel

internal data class AvcProfile(
    val profile: Int,
    val level: Int,
) {
    private class Level(
        val id: Int,
        val blocksPerSecond: Long,
        val blocks: Long,
        val bitrate: Int,
    )

    companion object {
        private const val BLOCK_EDGE = 16
        private val WANTED =
            listOf(CodecProfileLevel.AVCProfileConstrainedHigh, CodecProfileLevel.AVCProfileHigh)
        private val LEVELS =
            listOf(
                Level(CodecProfileLevel.AVCLevel31, 108_000, 3_600, 17_500_000),
                Level(CodecProfileLevel.AVCLevel32, 216_000, 5_120, 25_000_000),
                Level(CodecProfileLevel.AVCLevel4, 245_760, 8_192, 25_000_000),
                Level(CodecProfileLevel.AVCLevel41, 245_760, 8_192, 62_500_000),
                Level(CodecProfileLevel.AVCLevel42, 522_240, 8_704, 62_500_000),
                Level(CodecProfileLevel.AVCLevel5, 589_824, 22_080, 168_750_000),
                Level(CodecProfileLevel.AVCLevel51, 983_040, 36_864, 300_000_000),
                Level(CodecProfileLevel.AVCLevel52, 2_073_600, 36_864, 300_000_000),
            )

        fun choose(
            listed: List<AvcProfile>,
            size: VideoSize,
            framerate: Int,
            bitrate: Int,
        ): AvcProfile? {
            val blocks = blocks(size.width) * blocks(size.height)
            val level =
                LEVELS
                    .firstOrNull {
                        blocks <= it.blocks &&
                            blocks * framerate <= it.blocksPerSecond &&
                            bitrate <= it.bitrate
                    }?.id ?: return null
            return WANTED
                .firstOrNull { wanted -> listed.any { it.profile == wanted && it.level >= level } }
                ?.let { AvcProfile(it, level) }
        }

        private fun blocks(edge: Int): Long = ((edge + BLOCK_EDGE - 1) / BLOCK_EDGE).toLong()
    }
}
