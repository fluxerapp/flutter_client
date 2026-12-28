package com.fluxer.voice.engine

import android.media.MediaCodec
import android.media.MediaFormat
import android.os.Build
import android.os.Handler
import android.os.HandlerThread
import android.os.Looper
import android.os.Process
import android.os.SystemClock
import io.flutter.view.TextureRegistry
import java.util.ArrayDeque

internal class VideoView(
    val connection: Int,
    val sessionId: String,
    private val producer: TextureRegistry.SurfaceProducer,
    private val library: EngineLibrary,
    private val sizeChanged: (Long, Int, Int) -> Unit,
) {
    private class Input(
        val data: ByteArray,
        val keyframe: Boolean,
    )

    val id: Long = producer.id()

    private val thread = HandlerThread("fluxer-voice-decoder", Process.THREAD_PRIORITY_DISPLAY).apply { start() }
    private val handler = Handler(thread.looper)
    private val main = Handler(Looper.getMainLooper())
    private val waiting = ArrayDeque<Input>()
    private val free = ArrayDeque<Int>()
    private var surface = producer.surface
    private var codec: MediaCodec? = null
    private var size = VideoSize(0, 0)
    private var needsKeyframe = true
    private var closed = false
    private var surfaceLost = false

    private val surfaceListener =
        object : TextureRegistry.SurfaceProducer.Callback {
            override fun onSurfaceAvailable() {
                handler.post {
                    surfaceLost = false
                    restart()
                }
            }

            override fun onSurfaceCleanup() {
                handler.post {
                    surfaceLost = true
                    closeCodec()
                }
            }
        }

    init {
        producer.setCallback(surfaceListener)
        requestKeyframe()
    }

    fun receive(
        data: ByteArray,
        keyframe: Boolean,
    ) {
        handler.post {
            if (closed || surfaceLost || (needsKeyframe && !keyframe)) {
                return@post
            }
            if (waiting.size >= WAITING_FRAMES_MAX) {
                waiting.clear()
                needsKeyframe = true
                requestKeyframe()
                return@post
            }
            if (codec == null && !open()) {
                handler.postDelayed(::retry, RETRY_MILLIS)
                return@post
            }
            needsKeyframe = false
            waiting.add(Input(data, keyframe))
            feed()
        }
    }

    fun close() {
        handler.post {
            closed = true
            closeCodec()
            thread.quitSafely()
            main.post {
                producer.setCallback(null)
                producer.release()
            }
        }
    }

    private fun requestKeyframe() = library.requestKeyframe(connection, sessionId)

    private fun retry() {
        if (!closed && codec == null) {
            requestKeyframe()
        }
    }

    private fun open(): Boolean {
        val format =
            MediaFormat.createVideoFormat(
                MediaFormat.MIMETYPE_VIDEO_AVC,
                INITIAL_WIDTH,
                INITIAL_HEIGHT,
            )
        format.setInteger(MediaFormat.KEY_PRIORITY, REALTIME_PRIORITY)
        format.setInteger(MediaFormat.KEY_MAX_INPUT_SIZE, INPUT_BYTES_MAX)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            format.setInteger(MediaFormat.KEY_LOW_LATENCY, 1)
        }
        return try {
            val next = MediaCodec.createDecoderByType(MediaFormat.MIMETYPE_VIDEO_AVC)
            codec = next
            next.setCallback(callback, handler)
            surface = producer.surface
            next.configure(format, surface, null, 0)
            next.start()
            true
        } catch (_: Exception) {
            closeCodec()
            false
        }
    }

    private fun closeCodec() {
        val previous = codec
        codec = null
        waiting.clear()
        free.clear()
        needsKeyframe = true
        try {
            previous?.stop()
        } catch (_: IllegalStateException) {
        }
        previous?.release()
    }

    private fun restart() {
        closeCodec()
        if (!closed) {
            requestKeyframe()
        }
    }

    private fun feed() {
        val codec = codec ?: return
        while (waiting.isNotEmpty() && free.isNotEmpty()) {
            val input = waiting.poll() ?: return
            val index = free.poll() ?: return
            try {
                val buffer = codec.getInputBuffer(index)
                if (buffer == null || buffer.capacity() < input.data.size) {
                    restart()
                    return
                }
                buffer.clear()
                buffer.put(input.data)
                codec.queueInputBuffer(
                    index,
                    0,
                    input.data.size,
                    SystemClock.elapsedRealtimeNanos() / NANOS_PER_MICRO,
                    if (input.keyframe) MediaCodec.BUFFER_FLAG_KEY_FRAME else 0,
                )
            } catch (_: IllegalStateException) {
                restart()
                return
            }
        }
    }

    private val callback =
        object : MediaCodec.Callback() {
            override fun onInputBufferAvailable(
                codec: MediaCodec,
                index: Int,
            ) {
                if (codec === this@VideoView.codec) {
                    free.add(index)
                    feed()
                }
            }

            override fun onOutputBufferAvailable(
                codec: MediaCodec,
                index: Int,
                info: MediaCodec.BufferInfo,
            ) {
                if (codec !== this@VideoView.codec) {
                    return
                }
                try {
                    codec.releaseOutputBuffer(index, info.size > 0)
                } catch (_: IllegalStateException) {
                    restart()
                    return
                }
                val micros =
                    SystemClock.elapsedRealtimeNanos() / NANOS_PER_MICRO - info.presentationTimeUs
                library.reportDecoded(
                    connection,
                    sessionId,
                    size.width,
                    size.height,
                    micros.coerceIn(0, Int.MAX_VALUE.toLong()).toInt(),
                )
            }

            override fun onOutputFormatChanged(
                codec: MediaCodec,
                format: MediaFormat,
            ) {
                if (codec !== this@VideoView.codec) {
                    return
                }
                val next = visibleSize(format)
                if (next == size) {
                    return
                }
                size = next
                producer.setSize(next.width, next.height)
                surface = producer.surface
                try {
                    codec.setOutputSurface(surface)
                } catch (_: IllegalStateException) {
                    restart()
                } catch (_: IllegalArgumentException) {
                    restart()
                }
                sizeChanged(id, next.width, next.height)
            }

            override fun onError(
                codec: MediaCodec,
                error: MediaCodec.CodecException,
            ) {
                if (codec === this@VideoView.codec) {
                    restart()
                }
            }
        }

    private companion object {
        const val WAITING_FRAMES_MAX = 30
        const val RETRY_MILLIS = 1_000L
        const val INITIAL_WIDTH = 1_280
        const val INITIAL_HEIGHT = 720
        const val INPUT_BYTES_MAX = 2_000_000
        const val NANOS_PER_MICRO = 1_000L

        fun visibleSize(format: MediaFormat): VideoSize {
            fun span(
                start: String,
                end: String,
                whole: String,
            ): Int =
                if (format.containsKey(start) && format.containsKey(end)) {
                    format.getInteger(end) - format.getInteger(start) + 1
                } else {
                    format.getInteger(whole)
                }
            return VideoSize(
                span("crop-left", "crop-right", MediaFormat.KEY_WIDTH),
                span("crop-top", "crop-bottom", MediaFormat.KEY_HEIGHT),
            )
        }
    }
}
