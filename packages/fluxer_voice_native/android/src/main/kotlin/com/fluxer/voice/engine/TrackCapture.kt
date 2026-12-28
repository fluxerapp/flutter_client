package com.fluxer.voice.engine

import android.os.Handler
import android.os.HandlerThread
import android.os.Process
import android.os.SystemClock
import com.cloudwebrtc.webrtc.FlutterWebRTCPlugin
import com.cloudwebrtc.webrtc.utils.EglUtils
import com.cloudwebrtc.webrtc.video.LocalVideoTrack
import org.webrtc.EglBase
import org.webrtc.GlRectDrawer
import org.webrtc.VideoFrame
import org.webrtc.VideoFrameDrawer
import org.webrtc.VideoSink
import org.webrtc.VideoTrack
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicInteger

internal class TrackCapture private constructor(
    private val track: VideoTrack,
    private var limits: EncoderLimits,
    output: (EncodedFrame) -> Unit,
) : Capture,
    VideoSink {
    private val thread = HandlerThread("fluxer-voice-capture", Process.THREAD_PRIORITY_DISPLAY).apply { start() }
    private val handler = Handler(thread.looper)
    private val pending = AtomicInteger()
    private val encoder = VideoEncoder(output) { handler.post(::fail) }
    private var egl: EglBase? = null
    private var drawer: GlRectDrawer? = null
    private var frameDrawer: VideoFrameDrawer? = null
    private var size: VideoSize? = null
    private var lastFrameNanos: Long? = null
    private var retryAtMillis = 0L

    @Volatile private var active = true

    init {
        track.addSink(this)
    }

    override fun onFrame(frame: VideoFrame) {
        if (!active || pending.get() >= PENDING_FRAMES_MAX) {
            return
        }
        pending.incrementAndGet()
        frame.retain()
        val posted =
            handler.post {
                try {
                    encode(frame)
                } catch (_: RuntimeException) {
                    fail()
                } finally {
                    frame.release()
                    pending.decrementAndGet()
                }
            }
        if (!posted) {
            frame.release()
            pending.decrementAndGet()
        }
    }

    override fun apply(limits: EncoderLimits) {
        handler.post {
            if (limits.maxFramerate != this.limits.maxFramerate) {
                closeEncoder()
            }
            this.limits = limits
            encoder.setBitrate(limits.bitrate)
        }
    }

    override fun setActive(active: Boolean) {
        this.active = active
    }

    override fun requestKeyframe() {
        handler.post(encoder::requestKeyframe)
    }

    override fun stop() {
        track.removeSink(this)
        handler.post {
            closeEncoder()
            encoder.release()
            thread.quitSafely()
        }
    }

    private fun encode(frame: VideoFrame) {
        if (SystemClock.elapsedRealtime() < retryAtMillis || !isDue(frame.timestampNs)) {
            return
        }
        val wanted = limits.sizeFor(frame.rotatedWidth, frame.rotatedHeight)
        if (wanted != size) {
            open(wanted)
        }
        val egl = egl ?: return
        lastFrameNanos = frame.timestampNs
        frameDrawer?.drawFrame(frame, drawer, null, 0, 0, wanted.width, wanted.height)
        egl.swapBuffers(frame.timestampNs)
    }

    private fun isDue(nanos: Long): Boolean {
        val last = lastFrameNanos ?: return true
        if (limits.maxFramerate <= 0 || nanos <= last) {
            return true
        }
        val interval = TimeUnit.SECONDS.toNanos(1) / limits.maxFramerate
        return nanos - last >= interval * 9 / 10
    }

    private fun open(wanted: VideoSize) {
        closeEncoder()
        val surface = encoder.open(wanted, limits) ?: return fail()
        val next = EglBase.create(EglUtils.getRootEglBaseContext(), EglBase.CONFIG_RECORDABLE)
        egl = next
        next.createSurface(surface)
        next.makeCurrent()
        drawer = GlRectDrawer()
        frameDrawer = VideoFrameDrawer()
        size = wanted
    }

    private fun fail() {
        closeEncoder()
        retryAtMillis = SystemClock.elapsedRealtime() + ENCODER_RETRY_MILLIS
    }

    private fun closeEncoder() {
        encoder.close()
        frameDrawer?.release()
        drawer?.release()
        egl?.release()
        frameDrawer = null
        drawer = null
        egl = null
        size = null
    }

    companion object {
        private const val PENDING_FRAMES_MAX = 2

        fun start(
            trackId: String,
            limits: EncoderLimits,
            output: (EncodedFrame) -> Unit,
        ): TrackCapture? {
            val local = FlutterWebRTCPlugin.sharedSingleton?.getLocalTrack(trackId)
            val track = (local as? LocalVideoTrack)?.track as? VideoTrack ?: return null
            return TrackCapture(track, limits, output)
        }
    }
}
