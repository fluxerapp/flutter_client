package com.fluxer.voice.engine

import android.os.Handler
import android.os.HandlerThread
import android.os.Process
import com.cloudwebrtc.webrtc.FlutterWebRTCPlugin
import com.cloudwebrtc.webrtc.video.LocalVideoTrack
import org.webrtc.VideoFrame
import org.webrtc.VideoSink
import org.webrtc.VideoTrack
import java.util.concurrent.atomic.AtomicInteger

internal class TrackCapture private constructor(
    private val track: VideoTrack,
    private var requested: EncoderLimits,
    private val output: (EncodedFrame) -> Unit,
    private val codecFailed: (VideoCodec) -> Unit,
    private val stalled: (() -> Unit)?,
) : Capture,
    VideoSink {
    private val thread = HandlerThread("fluxer-voice-capture", Process.THREAD_PRIORITY_DISPLAY).apply { start() }
    private val handler = Handler(thread.looper)
    private val pending = AtomicInteger()
    private val layers = sortedMapOf<Int, LayerCapture>()
    private val renderer = FrameRenderer()
    private val watch = FrameWatch()
    private val frameCheck = Runnable(::checkFrames)

    private var stopped = false

    @Volatile private var active = false

    init {
        track.addSink(this)
        if (stalled != null) {
            handler.post(frameCheck)
        }
    }

    override fun onFrame(frame: VideoFrame) {
        if (watch.frameEndsStall()) {
            handler.post(frameCheck)
        }
        if (!active || pending.get() >= PENDING_FRAMES_MAX) {
            return
        }
        pending.incrementAndGet()
        frame.retain()
        val posted =
            handler.post {
                try {
                    layers.values.forEach { it.encode(frame, requested) }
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

    override fun apply(control: LayerControl) {
        handler.post {
            if (stopped) {
                return@post
            }
            val layer = layers[control.layer]
            if (layer != null) {
                layer.apply(control)
            } else if (control.active) {
                layers[control.layer] = LayerCapture(control, handler, renderer, output, codecFailed)
            }
            active = layers.values.any(LayerCapture::isActive)
        }
    }

    override fun request(limits: EncoderLimits) {
        handler.post { requested = limits }
    }

    override fun requestKeyframe() {
        handler.post { layers.values.forEach(LayerCapture::requestKeyframe) }
    }

    override fun stop() {
        track.removeSink(this)
        handler.post {
            stopped = true
            handler.removeCallbacks(frameCheck)
            layers.values.forEach(LayerCapture::release)
            layers.clear()
            thread.quitSafely()
        }
    }

    private fun checkFrames() {
        if (stopped) {
            return
        }
        val left = watch.millisLeft()
        if (left > 0) {
            handler.postDelayed(frameCheck, left)
        } else {
            stalled?.invoke()
        }
    }

    companion object {
        private const val PENDING_FRAMES_MAX = 2

        fun start(
            trackId: String,
            limits: EncoderLimits,
            output: (EncodedFrame) -> Unit,
            codecFailed: (VideoCodec) -> Unit,
            stalled: (() -> Unit)?,
        ): TrackCapture? {
            val local = FlutterWebRTCPlugin.sharedSingleton?.getLocalTrack(trackId)
            val track = (local as? LocalVideoTrack)?.track as? VideoTrack ?: return null
            return TrackCapture(track, limits, output, codecFailed, stalled)
        }
    }
}
