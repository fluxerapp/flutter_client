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

internal class EncodedFrame(
    val data: ByteBuffer,
    val offset: Int,
    val length: Int,
    val capturedMicros: Long,
    val width: Int,
    val height: Int,
    val framerate: Int,
    val keyframe: Boolean,
)

internal const val REALTIME_PRIORITY = 0

internal class VideoEncoder(
    private val output: (EncodedFrame) -> Unit,
    private val failed: () -> Unit,
) {
    private val thread = HandlerThread("fluxer-voice-encoder", Process.THREAD_PRIORITY_DISPLAY).apply { start() }
    private val handler = Handler(thread.looper)

    private val lock = Any()
    private var codec: MediaCodec? = null
    private var config: ByteArray? = null
    private var size = VideoSize(0, 0)
    private var framerate = DEFAULT_FRAMERATE
    private var bitrate = DEFAULT_BITRATE

    @Volatile var keyframes = 0
        private set

    fun open(
        size: VideoSize,
        limits: EncoderLimits,
    ): Surface? =
        synchronized(lock) {
            close()
            this.size = size
            framerate = limits.maxFramerate.takeIf { it > 0 } ?: DEFAULT_FRAMERATE
            bitrate = limits.bitrate.takeIf { it > 0 } ?: DEFAULT_BITRATE
            try {
                val next = MediaCodec.createEncoderByType(MediaFormat.MIMETYPE_VIDEO_AVC)
                codec = next
                next.setCallback(callback, handler)
                next.configure(format(), null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
                next.createInputSurface().also { next.start() }
            } catch (_: Exception) {
                close()
                null
            }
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
            config = null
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

    private fun update(fill: Bundle.() -> Unit) {
        try {
            codec?.setParameters(Bundle().apply(fill))
        } catch (_: IllegalStateException) {
        }
    }

    private fun format(): MediaFormat =
        MediaFormat.createVideoFormat(MediaFormat.MIMETYPE_VIDEO_AVC, size.width, size.height).apply {
            setInteger(
                MediaFormat.KEY_COLOR_FORMAT,
                MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface,
            )
            setInteger(MediaFormat.KEY_BIT_RATE, bitrate)
            setInteger(MediaFormat.KEY_FRAME_RATE, framerate)
            setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, KEYFRAME_INTERVAL_SECONDS)
            setInteger(
                MediaFormat.KEY_BITRATE_MODE,
                MediaCodecInfo.EncoderCapabilities.BITRATE_MODE_CBR,
            )
            setLong(MediaFormat.KEY_REPEAT_PREVIOUS_FRAME_AFTER, REPEAT_AFTER_MICROS)
            setInteger(MediaFormat.KEY_PRIORITY, REALTIME_PRIORITY)
            setInteger(MediaFormat.KEY_LATENCY, LATENCY_FRAMES)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                setFloat(MediaFormat.KEY_MAX_FPS_TO_ENCODER, framerate.toFloat())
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
                if (synchronized(lock) { codec === this@VideoEncoder.codec }) {
                    failed()
                }
            }

            override fun onOutputFormatChanged(
                codec: MediaCodec,
                format: MediaFormat,
            ) = Unit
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
            config = ByteArray(info.size).also(buffer::get)
            return
        }
        val keyframe = info.flags and MediaCodec.BUFFER_FLAG_KEY_FRAME != 0
        if (keyframe) {
            keyframes++
        }
        val parameters = config.takeIf { keyframe }
        val whole =
            parameters?.let {
                ByteBuffer.allocateDirect(it.size + info.size).put(it).put(buffer)
            }
        output(
            EncodedFrame(
                data = whole ?: buffer,
                offset = if (whole == null) info.offset else 0,
                length = info.size + (parameters?.size ?: 0),
                capturedMicros = info.presentationTimeUs,
                width = size.width,
                height = size.height,
                framerate = framerate,
                keyframe = keyframe,
            ),
        )
    }

    private companion object {
        const val DEFAULT_FRAMERATE = 30
        const val DEFAULT_BITRATE = 1_500_000
        const val KEYFRAME_INTERVAL_SECONDS = 3_600
        const val REPEAT_AFTER_MICROS = 500_000L
        const val LATENCY_FRAMES = 1
    }
}
