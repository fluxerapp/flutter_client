package com.fluxer.voice.engine

import android.content.Context
import android.hardware.display.DisplayManager
import android.hardware.display.VirtualDisplay
import android.media.projection.MediaProjection
import android.os.Build
import android.os.Handler
import android.os.HandlerThread
import android.util.DisplayMetrics
import android.view.Display
import android.view.Surface

internal class ScreenCapture(
    context: Context,
    private val projection: MediaProjection,
    private var limits: EncoderLimits,
    shareAudio: Boolean,
    video: (EncodedFrame) -> Unit,
    audio: (FloatArray, Int) -> Unit,
    private val ended: () -> Unit,
) : Capture {
    private val thread = HandlerThread("fluxer-voice-screen").apply { start() }
    private val handler = Handler(thread.looper)
    private val displays = context.getSystemService(DisplayManager::class.java)
    private val retry = Runnable(::reopen)
    private val redraw = Runnable(::redrawStillScreen)
    private val encoder = VideoEncoder(video) { handler.post(::reopenLater) }
    private var virtualDisplay: VirtualDisplay? = null
    private var surface: Surface? = null
    private var snapshot: ScreenSnapshot? = null
    private var size: VideoSize? = null
    private var framerate = 0
    private var stopped = false
    private var active = true
    private var keyframesBefore: Int? = null
    private var shared: PlaybackAudio? = null

    private val projectionCallback =
        object : MediaProjection.Callback() {
            override fun onStop() {
                if (!stopped) {
                    ended()
                }
            }
        }

    private val displayListener =
        object : DisplayManager.DisplayListener {
            override fun onDisplayAdded(displayId: Int) = Unit

            override fun onDisplayRemoved(displayId: Int) = Unit

            override fun onDisplayChanged(displayId: Int) {
                if (displayId == Display.DEFAULT_DISPLAY) {
                    sync()
                }
            }
        }

    init {
        projection.registerCallback(projectionCallback, handler)
        displays.registerDisplayListener(displayListener, handler)
        if (shareAudio && Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            shared = PlaybackAudio.start(context, projection, audio)
        }
        handler.post(::sync)
    }

    override fun apply(limits: EncoderLimits) {
        handler.post {
            this.limits = limits
            encoder.setBitrate(limits.bitrate)
            sync()
        }
    }

    override fun setActive(active: Boolean) {
        handler.post {
            if (active == this.active) {
                return@post
            }
            this.active = active
            if (active) {
                reopen()
            } else {
                draw(null)
                encoder.close()
            }
        }
    }

    override fun requestKeyframe() {
        handler.post {
            encoder.requestKeyframe()
            if (keyframesBefore == null) {
                keyframesBefore = encoder.keyframes
                handler.postDelayed(redraw, STILL_SCREEN_MILLIS)
            }
        }
    }

    fun takeSnapshot(
        maxLongEdge: Int,
        finished: (VideoSnapshot?) -> Unit,
    ) {
        val posted =
            handler.post {
                val display = virtualDisplay
                val current = size
                if (stopped || snapshot != null || display == null || current == null) {
                    finished(null)
                    return@post
                }
                val next =
                    ScreenSnapshot(
                        size = current,
                        maxLongEdge = maxLongEdge,
                        handler = handler,
                        released = {
                            snapshot = null
                            display.surface = surface
                        },
                        finished = finished,
                    )
                snapshot = next
                display.surface = next.surface
            }
        if (!posted) {
            finished(null)
        }
    }

    override fun stop() {
        handler.post {
            if (stopped) {
                return@post
            }
            stopped = true
            displays.unregisterDisplayListener(displayListener)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                shared?.stop()
            }
            snapshot?.cancel()
            virtualDisplay?.release()
            encoder.release()
            handler.removeCallbacks(retry)
            handler.removeCallbacks(redraw)
            projection.unregisterCallback(projectionCallback)
            projection.stop()
            thread.quitSafely()
        }
    }

    private fun reopen() {
        size = null
        sync()
    }

    private fun redrawStillScreen() {
        val before = keyframesBefore
        keyframesBefore = null
        if (active && before == encoder.keyframes) {
            reopen()
        }
    }

    private fun reopenLater() {
        handler.removeCallbacks(retry)
        handler.postDelayed(retry, ENCODER_RETRY_MILLIS)
    }

    private fun sync() {
        if (stopped || !active) {
            return
        }
        val metrics = DisplayMetrics()
        @Suppress("DEPRECATION")
        displays.getDisplay(Display.DEFAULT_DISPLAY)?.getRealMetrics(metrics) ?: return
        val wanted = limits.sizeFor(metrics.widthPixels, metrics.heightPixels)
        if (wanted == size && limits.maxFramerate == framerate) {
            return
        }
        size = null
        draw(null)
        val surface = encoder.open(wanted, limits) ?: return reopenLater()
        size = wanted
        framerate = limits.maxFramerate
        val display = virtualDisplay
        if (display == null) {
            start(wanted, metrics.densityDpi, surface)
        } else {
            display.resize(wanted.width, wanted.height, metrics.densityDpi)
            draw(surface)
        }
    }

    private fun draw(next: Surface?) {
        surface = next
        snapshot?.cancel()
        virtualDisplay?.surface = next
    }

    private fun start(
        size: VideoSize,
        density: Int,
        surface: Surface,
    ) {
        try {
            virtualDisplay =
                projection.createVirtualDisplay(
                    "FluxerScreenShare",
                    size.width,
                    size.height,
                    density,
                    DisplayManager.VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR,
                    surface,
                    null,
                    handler,
                )
            this.surface = surface
        } catch (_: RuntimeException) {
            ended()
        }
    }

    private companion object {
        const val STILL_SCREEN_MILLIS = 700L
    }
}
