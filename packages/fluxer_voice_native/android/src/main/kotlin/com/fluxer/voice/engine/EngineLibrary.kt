package com.fluxer.voice.engine

import android.content.Context
import java.nio.ByteBuffer

internal class EngineLibrary private constructor(
    private val engine: Long,
    listener: Listener,
) {
    interface Listener {
        fun onFrame(
            connection: Int,
            sessionId: String,
            data: ByteArray,
            keyframe: Boolean,
        )

        fun onControl(
            connection: Int,
            bitrate: Int,
            maxFramerate: Int,
            maxLongEdge: Int,
            maxPixels: Long,
            active: Boolean,
            keyframe: Boolean,
        )
    }

    private var listenerHandle = nativeSetListener(engine, listener)
    private var attached = true

    @Synchronized
    fun detach() {
        if (attached) {
            attached = false
            nativeClearListener(engine, listenerHandle)
            listenerHandle = 0
        }
    }

    @Synchronized
    fun retire() {
        if (attached) {
            nativeRetire(engine)
        }
    }

    @Synchronized
    fun pushVideo(
        connection: Int,
        frame: EncodedFrame,
    ) {
        if (attached) {
            nativePushVideo(
                engine,
                connection,
                frame.data,
                frame.offset,
                frame.length,
                frame.capturedMicros,
                frame.width,
                frame.height,
                frame.framerate,
                frame.keyframe,
            )
        }
    }

    @Synchronized
    fun reportDecoded(
        connection: Int,
        sessionId: String,
        width: Int,
        height: Int,
        decodeMicros: Int,
    ) {
        if (attached) {
            nativeReportDecoded(engine, connection, sessionId, width, height, decodeMicros, false)
        }
    }

    @Synchronized
    fun requestKeyframe(
        connection: Int,
        sessionId: String,
    ) {
        if (attached) {
            nativeReportDecoded(engine, connection, sessionId, 0, 0, 0, true)
        }
    }

    @Synchronized
    fun pushScreenAudio(
        connection: Int,
        samples: FloatArray,
        frames: Int,
        channels: Int,
    ) {
        if (attached) {
            nativePushScreenAudio(engine, connection, samples, frames, channels)
        }
    }

    companion object {
        private val loaded: Boolean by lazy {
            try {
                System.loadLibrary("fluxer_voice_native")
                true
            } catch (_: UnsatisfiedLinkError) {
                false
            }
        }

        fun prepare(context: Context): Boolean {
            if (loaded) {
                nativeInit(context.applicationContext)
            }
            return loaded
        }

        fun attach(
            engine: Long,
            listener: Listener,
        ): EngineLibrary? = if (loaded) EngineLibrary(engine, listener) else null

        @JvmStatic
        private external fun nativeInit(context: Context)

        @JvmStatic
        private external fun nativeSetListener(
            engine: Long,
            listener: Listener,
        ): Long

        @JvmStatic
        private external fun nativeClearListener(
            engine: Long,
            listener: Long,
        )

        @JvmStatic
        private external fun nativeRetire(engine: Long)

        @JvmStatic
        private external fun nativePushVideo(
            engine: Long,
            connection: Int,
            data: ByteBuffer,
            offset: Int,
            length: Int,
            capturedMicros: Long,
            width: Int,
            height: Int,
            framerate: Int,
            keyframe: Boolean,
        )

        @JvmStatic
        private external fun nativeReportDecoded(
            engine: Long,
            connection: Int,
            sessionId: String,
            width: Int,
            height: Int,
            decodeMicros: Int,
            needsKeyframe: Boolean,
        )

        @JvmStatic
        private external fun nativePushScreenAudio(
            engine: Long,
            connection: Int,
            samples: FloatArray,
            frames: Int,
            channels: Int,
        )
    }
}
