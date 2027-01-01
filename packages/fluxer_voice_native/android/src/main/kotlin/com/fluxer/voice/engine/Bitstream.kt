package com.fluxer.voice.engine

import java.nio.ByteBuffer

internal object Bitstream {
    private const val AV1_CONFIG_HEADER_BYTES = 4
    private const val AV1_CONFIG_MARKER = 0x81
    private const val AV1_SEQUENCE_HEADER = 1
    private const val AV1_TEMPORAL_DELIMITER = 2
    private const val H264_SLICE_LAST = 5
    private const val START_CODE_BYTES = 3

    fun parameters(
        codec: VideoCodec,
        config: ByteArray,
    ): ByteArray? =
        when (codec) {
            VideoCodec.H264, VideoCodec.H265 -> config
            VideoCodec.AV1 -> {
                val header = config.firstOrNull()?.toInt()?.and(0xFF)
                if (header == AV1_CONFIG_MARKER) {
                    config.copyOfRange(minOf(AV1_CONFIG_HEADER_BYTES, config.size), config.size)
                } else {
                    config
                }.takeIf(ByteArray::isNotEmpty)
            }
            VideoCodec.VP8, VideoCodec.VP9 -> null
        }

    fun hasSequenceHeader(unit: ByteBuffer): Boolean {
        val start = unit.position()
        val kind = { index: Int -> if (index < unit.limit()) unit.get(index).toInt() shr 3 and 0x0F else -1 }
        val first = kind(start)
        return first == AV1_SEQUENCE_HEADER ||
            first == AV1_TEMPORAL_DELIMITER && kind(start + 2) == AV1_SEQUENCE_HEADER
    }

    fun isDroppableH264(unit: ByteBuffer): Boolean {
        var index = unit.position()
        while (index + START_CODE_BYTES < unit.limit()) {
            if (unit.get(index).toInt() == 0 && unit.get(index + 1).toInt() == 0 && unit.get(index + 2).toInt() == 1) {
                val header = unit.get(index + START_CODE_BYTES).toInt()
                if (header and 0x1F in 1..H264_SLICE_LAST) {
                    return header and 0x60 == 0
                }
                index += START_CODE_BYTES
            } else {
                index++
            }
        }
        return false
    }
}
