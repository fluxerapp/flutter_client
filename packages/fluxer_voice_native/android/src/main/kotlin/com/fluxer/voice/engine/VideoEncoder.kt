package com.fluxer.voice.engine

import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaFormat
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.HandlerThread
import android.os.Process
import android.view.Surface
import java.nio.ByteBuffer
import java.util.concurrent.ConcurrentHashMap

internal class EncodedFrame(
    val layer: Int,
    val format: EncoderFormat,
    val data: ByteBuffer,
    val offset: Int,
    val length: Int,
    val capturedMicros: Long,
    val bitrate: Int,
    val encodeMicros: Int,
    val temporalId: Int,
    val temporalLayers: Int,
    val hardware: Boolean,
    val keyframe: Boolean,
)

internal const val REALTIME_PRIORITY = 0

internal class VideoEncoder(
    private val layer: Int,
    private val repeatsStillPicture: Boolean,
    private val output: (EncodedFrame) -> Unit,
    private val failed: () -> Unit,
) {
    private val thread = HandlerThread("fluxer-voice-encoder", Process.THREAD_PRIORITY_DISPLAY).apply { start() }
    private val handler = Handler(thread.looper)

    private val lock = Any()
    private val submitted = ConcurrentHashMap<Long, Long>()
    private var codec: MediaCodec? = null
    private var info: MediaCodecInfo? = null
    private var parameters: ByteArray? = null
    private var format = EncoderFormat(VideoCodec.H264, VideoSize(0, 0), 0)
    private var bitrate = BITRATE_DEFAULT
    private var layered = false
    private var profile: AvcProfile? = null
    private val choice = CodecChoice()
    private val withoutProfile = mutableSetOf<String>()

    @Volatile private var lastOutputNanos = 0L

    @Volatile var keyframes = 0
        private set

    @Volatile private var outputs = 0

    @Volatile var wasShort = false
        private set

    val isStable: Boolean
        get() = outputs >= STABLE_OUTPUTS

    val sinceOutputMillis: Long
        get() = (System.nanoTime() - lastOutputNanos) / NANOS_PER_MILLI

    fun open(
        format: EncoderFormat,
        bitrate: Int,
    ): Surface? =
        synchronized(lock) {
            close()
            outputs = 0
            wasShort = false
            lastOutputNanos = System.nanoTime()
            this.format = format
            this.bitrate = bitrate.takeIf { it > 0 } ?: BITRATE_DEFAULT
            choice
                .among(
                    CodecCatalog.encoders(format.codec, format.size.height, format.encoder),
                    MediaCodecInfo::getName,
                ).firstNotNullOfOrNull(::start)
                .also {
                    if (it == null) {
                        choice.forgiveBroken()
                    } else {
                        wasShort = false
                    }
                }
        }

    fun markSubmitted(capturedNanos: Long) {
        submitted[capturedNanos / NANOS_PER_MICRO] = System.nanoTime()
    }

    fun setBitrate(value: Int) {
        if (value > 0 && value != bitrate) {
            bitrate = value
            update { putInt(MediaCodec.PARAMETER_KEY_VIDEO_BITRATE, value) }
        }
    }

    fun requestKeyframe() = update { putInt(MediaCodec.PARAMETER_KEY_REQUEST_SYNC_FRAME, 0) }

    fun close() {
        synchronized(lock) {
            val previous = codec ?: return
            codec = null
            parameters = null
            submitted.clear()
            try {
                previous.stop()
            } catch (_: IllegalStateException) {
            }
            previous.release()
        }
    }

    fun release() {
        close()
        thread.quitSafely()
    }

    private fun start(candidate: MediaCodecInfo): Surface? {
        profile = profileFor(candidate)
        while (true) {
            try {
                return create(candidate)
            } catch (error: Exception) {
                close()
                if (isShortage(error)) {
                    choice.markBusy(candidate.name)
                    wasShort = true
                    return null
                }
                if (profile == null) {
                    choice.markBroken(candidate.name)
                    return null
                }
                withoutProfile.add(candidate.name)
                profile = null
            }
        }
    }

    private fun create(candidate: MediaCodecInfo): Surface {
        val next = MediaCodec.createByCodecName(candidate.name)
        codec = next
        info = candidate
        next.setCallback(callback, handler)
        next.configure(mediaFormat(), null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
        layered = isLayered(next)
        return next.createInputSurface().also { next.start() }
    }

    private fun profileFor(candidate: MediaCodecInfo): AvcProfile? =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q &&
            format.codec == VideoCodec.H264 &&
            candidate.name !in withoutProfile &&
            CodecCatalog.isHardware(candidate)
        ) {
            AvcProfile.choose(
                CodecCatalog.avcProfiles(candidate),
                format.size,
                format.framerate,
                bitrate,
            )
        } else {
            null
        }

    private fun isLayered(codec: MediaCodec): Boolean =
        format.codec == VideoCodec.H264 &&
            codec.outputFormat.getString(MediaFormat.KEY_TEMPORAL_LAYERING) == TEMPORAL_LAYERING

    private fun update(fill: Bundle.() -> Unit) {
        try {
            codec?.setParameters(Bundle().apply(fill))
        } catch (_: IllegalStateException) {
        }
    }

    private fun mediaFormat(): MediaFormat =
        MediaFormat.createVideoFormat(format.codec.mime, format.size.width, format.size.height).apply {
            setInteger(
                MediaFormat.KEY_COLOR_FORMAT,
                MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface,
            )
            setInteger(MediaFormat.KEY_BIT_RATE, bitrate)
            setInteger(MediaFormat.KEY_FRAME_RATE, format.framerate)
            setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, KEYFRAME_INTERVAL_SECONDS)
            setInteger(
                MediaFormat.KEY_BITRATE_MODE,
                MediaCodecInfo.EncoderCapabilities.BITRATE_MODE_CBR,
            )
            if (repeatsStillPicture) {
                setLong(MediaFormat.KEY_REPEAT_PREVIOUS_FRAME_AFTER, REPEAT_AFTER_MICROS)
            }
            setInteger(MediaFormat.KEY_PRIORITY, REALTIME_PRIORITY)
            setInteger(MediaFormat.KEY_LATENCY, LATENCY_FRAMES)
            if (format.codec == VideoCodec.H264) {
                setString(MediaFormat.KEY_TEMPORAL_LAYERING, TEMPORAL_LAYERING)
            }
            setFloat(MAX_FRAMERATE_KEY, format.framerate.toFloat())
            profile?.let {
                setInteger(MediaFormat.KEY_PROFILE, it.profile)
                setInteger(MediaFormat.KEY_LEVEL, it.level)
                setInteger(MediaFormat.KEY_MAX_B_FRAMES, 0)
            }
        }

    private val callback =
        object : MediaCodec.Callback() {
            override fun onInputBufferAvailable(
                codec: MediaCodec,
                index: Int,
            ) = Unit

            override fun onOutputBufferAvailable(
                codec: MediaCodec,
                index: Int,
                info: MediaCodec.BufferInfo,
            ) {
                synchronized(lock) {
                    if (codec !== this@VideoEncoder.codec) {
                        return
                    }
                    try {
                        codec.getOutputBuffer(index)?.let { emit(it, info) }
                        codec.releaseOutputBuffer(index, false)
                    } catch (_: IllegalStateException) {
                    }
                }
            }

            override fun onError(
                codec: MediaCodec,
                error: MediaCodec.CodecException,
            ) {
                val current =
                    synchronized(lock) {
                        (codec === this@VideoEncoder.codec).also {
                            if (it) {
                                blame(error)
                            }
                        }
                    }
                if (current) {
                    failed()
                }
            }

            override fun onOutputFormatChanged(
                codec: MediaCodec,
                format: MediaFormat,
            ) = Unit
        }

    private fun blame(error: MediaCodec.CodecException) {
        val name = info?.name ?: return
        if (isShortage(error)) {
            choice.markBusy(name, worked = isStable)
            wasShort = true
        } else if (!isStable && profile != null) {
            withoutProfile.add(name)
        } else if (!isStable) {
            choice.markBroken(name)
        }
    }

    private fun emit(
        buffer: ByteBuffer,
        info: MediaCodec.BufferInfo,
    ) {
        if (info.size == 0) {
            return
        }
        buffer.position(info.offset).limit(info.offset + info.size)
        if (info.flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG != 0) {
            parameters = Bitstream.parameters(format.codec, ByteArray(info.size).also(buffer::get))
            return
        }
        val keyframe = info.flags and MediaCodec.BUFFER_FLAG_KEY_FRAME != 0
        outputs++
        if (keyframe) {
            keyframes++
        }
        val droppable = layered && !keyframe && Bitstream.isDroppableH264(buffer)
        val prefix =
            parameters.takeIf {
                keyframe && !(format.codec == VideoCodec.AV1 && Bitstream.hasSequenceHeader(buffer))
            }
        val whole =
            prefix?.let {
                ByteBuffer.allocateDirect(it.size + info.size).put(it).put(buffer)
            }
        output(
            EncodedFrame(
                layer = layer,
                format = format,
                data = whole ?: buffer,
                offset = if (whole == null) info.offset else 0,
                length = info.size + (prefix?.size ?: 0),
                capturedMicros = info.presentationTimeUs,
                bitrate = bitrate,
                encodeMicros = busyMicros(info.presentationTimeUs),
                temporalId = if (droppable) 1 else 0,
                temporalLayers = if (layered) TEMPORAL_LAYERS else 1,
                hardware = this.info?.let(CodecCatalog::isHardware) == true,
                keyframe = keyframe,
            ),
        )
    }

    private fun busyMicros(capturedMicros: Long): Int {
        val now = System.nanoTime()
        val started = submitted.remove(capturedMicros)
        val busy = if (started == null) 0 else now - maxOf(started, lastOutputNanos)
        lastOutputNanos = now
        submitted.keys.removeAll { it < capturedMicros }
        return (busy / NANOS_PER_MICRO).coerceIn(0, Int.MAX_VALUE.toLong()).toInt()
    }

    private companion object {
        const val BITRATE_DEFAULT = 1_500_000
        const val KEYFRAME_INTERVAL_SECONDS = 3_600
        const val REPEAT_AFTER_MICROS = 500_000L
        const val LATENCY_FRAMES = 1
        const val STABLE_OUTPUTS = 30
        const val MAX_FRAMERATE_KEY = "max-fps-to-encoder"
        const val NANOS_PER_MICRO = 1_000L
        const val NANOS_PER_MILLI = 1_000_000L
        const val TEMPORAL_LAYERS = 2
        const val TEMPORAL_LAYERING = "android.generic.2"
    }
}
