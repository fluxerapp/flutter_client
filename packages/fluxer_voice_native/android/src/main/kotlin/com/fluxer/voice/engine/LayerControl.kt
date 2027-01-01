package com.fluxer.voice.engine

internal enum class EncoderPreference {
    AUTOMATIC,
    HARDWARE,
    SOFTWARE,
    ;

    companion object {
        fun of(value: Int): EncoderPreference = entries.getOrElse(value) { AUTOMATIC }
    }
}

internal data class EncoderFormat(
    val codec: VideoCodec,
    val size: VideoSize,
    val framerate: Int,
    val encoder: EncoderPreference = EncoderPreference.AUTOMATIC,
)

internal data class LayerControl(
    val layer: Int,
    val codec: VideoCodec,
    val encoder: EncoderPreference,
    val scale: Double,
    val limits: EncoderLimits,
    val maxShortEdge: Int,
    val active: Boolean,
    val keyframe: Boolean,
) {
    fun formatFor(
        width: Int,
        height: Int,
        limits: EncoderLimits,
    ): EncoderFormat {
        val size = limits.sizeFor(width, height, maxShortEdge, scale)
        val wanted = limits.maxFramerate.takeIf { it > 0 } ?: FRAMERATE_DEFAULT
        return EncoderFormat(codec, size, minOf(wanted, codec.maxFramerate(size)), encoder)
    }

    private companion object {
        const val FRAMERATE_DEFAULT = 30
    }
}
