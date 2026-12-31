package com.fluxer.voice.engine

import android.content.Context
import android.os.Handler
import android.os.Looper
import java.nio.ByteBuffer

internal class EngineLibrary private constructor(
    private val engine: Long,
    listener: Listener,
) {
    interface Listener {
        fun onFrame(
            connection: Int,
            sessionId: String,
            codec: Int,
            data: ByteArray,
            keyframe: Boolean,
        )

        fun onControl(
            connection: Int,
            layer: Int,
            codec: Int,
            encoder: Int,
            scalePermille: Int,
            bitrate: Int,
            maxFramerate: Int,
            maxLongEdge: Int,
            maxShortEdge: Int,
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
                frame.layer,
                frame.format.codec.id,
                frame.data,
                frame.offset,
                frame.length,
                frame.capturedMicros,
                frame.format.size.width,
                frame.format.size.height,
                frame.format.framerate,
                frame.bitrate,
                frame.encodeMicros,
                frame.temporalId,
                frame.temporalLayers,
                frame.hardware,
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
        hardware: Boolean,
    ) {
        if (attached) {
            nativeReportDecoded(
                engine,
                connection,
                sessionId,
                width,
                height,
                decodeMicros,
                hardware,
                false,
            )
        }
    }

    @Synchronized
    fun codecFailed(
        connection: Int,
        codec: VideoCodec,
        encodes: Boolean,
    ) {
        if (attached) {
            nativeCodecFailed(engine, connection, codec.id, encodes)
        }
    }

    @Synchronized
    fun requestKeyframe(
        connection: Int,
        sessionId: String,
    ) {
        if (attached) {
            nativeReportDecoded(engine, connection, sessionId, 0, 0, 0, false, true)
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

        private val main = Handler(Looper.getMainLooper())
        private var guard: MicrophoneGuard? = null
        private var network: NetworkWatch? = null

        val microphoneSessions = MicrophoneSessions()

        fun prepare(context: Context): Boolean {
            if (loaded) {
                nativeInit(context.applicationContext)
                guard = guard ?: MicrophoneGuard(context.applicationContext, ::nativeHoldMicrophone)
                network = network ?: NetworkWatch(context.applicationContext, ::nativeNetworkChanged)
            }
            return loaded
        }

        @JvmStatic
        fun onMicrophoneOpened(
            session: Int,
            cancelsEcho: Boolean,
        ) {
            main.post {
                guard?.opened(session, cancelsEcho)
                microphoneSessions.opened(session)
            }
        }

        @JvmStatic
        fun onMicrophoneClosed() {
            main.post {
                guard?.closed()
                microphoneSessions.closed()
            }
        }

        fun attach(
            engine: Long,
            listener: Listener,
        ): EngineLibrary? = if (loaded) EngineLibrary(engine, listener) else null

        @JvmStatic
        private external fun nativeInit(context: Context)

        @JvmStatic
        private external fun nativeHoldMicrophone(held: Boolean)

        @JvmStatic
        private external fun nativeNetworkChanged()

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
            layer: Int,
            codec: Int,
            data: ByteBuffer,
            offset: Int,
            length: Int,
            capturedMicros: Long,
            width: Int,
            height: Int,
            framerate: Int,
            bitrate: Int,
            encodeMicros: Int,
            temporalId: Int,
            temporalLayers: Int,
            hardware: Boolean,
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
            hardware: Boolean,
            needsKeyframe: Boolean,
        )

        @JvmStatic
        private external fun nativeCodecFailed(
            engine: Long,
            connection: Int,
            codec: Int,
            encodes: Boolean,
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
