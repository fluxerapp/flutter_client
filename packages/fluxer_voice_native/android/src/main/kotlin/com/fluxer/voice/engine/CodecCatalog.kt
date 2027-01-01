package com.fluxer.voice.engine

import android.media.MediaCodecInfo
import android.media.MediaCodecList
import android.os.Build

internal object CodecCatalog {
    private const val SOFTWARE_BELOW_HEIGHT = 360
    private const val AV1_SOFTWARE_BELOW_HEIGHT = 270
    private const val PROBE_WIDTH = 1_920
    private const val PROBE_HEIGHT = 1_080
    private const val PROBE_FRAMERATE = 30.0
    private val HARDWARE_ONLY = setOf(VideoCodec.H265, VideoCodec.AV1)
    private val SOFTWARE_PREFIXES = listOf("omx.google.", "omx.sec.", "c2.android.", "c2.google.")

    private val infos: List<MediaCodecInfo> by lazy {
        MediaCodecList(MediaCodecList.REGULAR_CODECS).codecInfos.filterNot { info ->
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && info.isAlias
        }
    }

    fun encoders(
        codec: VideoCodec,
        height: Int,
        preference: EncoderPreference = EncoderPreference.AUTOMATIC,
    ): List<MediaCodecInfo> {
        val softwareBelow =
            if (codec == VideoCodec.AV1) AV1_SOFTWARE_BELOW_HEIGHT else SOFTWARE_BELOW_HEIGHT
        val softwareFirst =
            when (preference) {
                EncoderPreference.AUTOMATIC -> height < softwareBelow
                EncoderPreference.HARDWARE -> false
                EncoderPreference.SOFTWARE -> true
            }
        return usable(codec, encodes = true)
            .filter { takesSurface(it, codec) }
            .sortedBy { isHardware(it) == softwareFirst }
    }

    fun decoders(codec: VideoCodec): List<MediaCodecInfo> =
        usable(codec, encodes = false).sortedBy { !isHardware(it) }

    fun support(): List<VideoCodecSupport> =
        VideoCodec.entries.map { codec ->
            val encoders = if (codec == VideoCodec.VP9) emptyList() else encoders(codec, PROBE_HEIGHT)
            val decoders = decoders(codec)
            VideoCodecSupport(
                codec = codec.id.toLong(),
                hardwareEncoder = encoders.any(::isHardware),
                softwareEncoder = encoders.any { !isHardware(it) },
                hardwareDecoder = decoders.any(::isHardware),
                softwareDecoder = decoders.any { !isHardware(it) },
            )
        }

    fun avcProfiles(info: MediaCodecInfo): List<AvcProfile> =
        capabilities(info, VideoCodec.H264)
            ?.profileLevels
            .orEmpty()
            .map { AvcProfile(it.profile, it.level) }

    fun isHardware(info: MediaCodecInfo): Boolean =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            info.isHardwareAccelerated
        } else {
            SOFTWARE_PREFIXES.none(info.name.lowercase()::startsWith)
        }

    private fun usable(
        codec: VideoCodec,
        encodes: Boolean,
    ): List<MediaCodecInfo> =
        infos
            .filter { it.isEncoder == encodes && codec.mime in it.supportedTypes.map(String::lowercase) }
            .filter { codec !in HARDWARE_ONLY || isHardware(it) && isFast(it, codec) }

    private fun isFast(
        info: MediaCodecInfo,
        codec: VideoCodec,
    ): Boolean =
        capabilities(info, codec)
            ?.videoCapabilities
            ?.areSizeAndRateSupported(PROBE_WIDTH, PROBE_HEIGHT, PROBE_FRAMERATE) == true

    private fun takesSurface(
        info: MediaCodecInfo,
        codec: VideoCodec,
    ): Boolean =
        capabilities(info, codec)
            ?.colorFormats
            ?.contains(MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface) == true

    private fun capabilities(
        info: MediaCodecInfo,
        codec: VideoCodec,
    ): MediaCodecInfo.CodecCapabilities? =
        try {
            info.getCapabilitiesForType(codec.mime)
        } catch (_: IllegalArgumentException) {
            null
        }
}
