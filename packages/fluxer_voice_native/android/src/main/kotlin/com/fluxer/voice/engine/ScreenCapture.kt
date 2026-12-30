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
    private var requested: EncoderLimits,
    shareAudio: Boolean,
    video: (EncodedFrame) -> Unit,
    audio: (FloatArray, Int) -> Unit,
    codecFailed: (VideoCodec) -> Unit,
    private val ended: () -> Unit,
) : Capture {
    private val thread = HandlerThread("fluxer-voice-screen").apply { start() }
    private val handler = Handler(thread.looper)
    private val displays = context.getSystemService(DisplayManager::class.java)
    private val retry = Runnable(::reopen)
    private val redraw = Runnable(::redrawStillScreen)
    private val encoder = VideoEncoder(SCREEN_LAYER, repeatsStillPicture = true, video) { handler.post(::fail) }
    private var virtualDisplay: VirtualDisplay? = null
    private var surface: Surface? = null
    private var snapshot: ScreenSnapshot? = null
    private var control: LayerControl? = null
    private var format: EncoderFormat? = null
    private val retries = EncoderRetries(codecFailed = codecFailed)
    private var stopped = false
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
    }

    override fun apply(control: LayerControl) {
        if (control.layer != SCREEN_LAYER) {
            return
        }
        handler.post {
            val previous = this.control
            this.control = control
            if (previous?.codec != control.codec) {
                retries.reset()
            }
            if (control.active) {
                sync()
                if (control.keyframe) {
                    askForKeyframe()
                }
            } else if (previous?.active == true) {
                format = null
                draw(null)
                encoder.close()
            }
        }
    }

    override fun request(limits: EncoderLimits) {
        handler.post {
            requested = limits
            sync()
        }
    }

    override fun requestKeyframe() {
        handler.post(::askForKeyframe)
    }

    private fun askForKeyframe() {
        encoder.requestKeyframe()
        if (keyframesBefore == null) {
            keyframesBefore = encoder.keyframes
            handler.postDelayed(redraw, STILL_SCREEN_MILLIS)
        }
    }

    fun takeSnapshot(
        maxLongEdge: Int,
        finished: (VideoSnapshot?) -> Unit,
    ) {
        val posted =
            handler.post {
                val display = virtualDisplay
                val current = format?.size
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
        format = null
        sync()
    }

    private fun redrawStillScreen() {
        val before = keyframesBefore
        keyframesBefore = null
        if (control?.active == true && before == encoder.keyframes) {
            reopen()
        }
    }

    private fun fail() {
        format = null
        draw(null)
        encoder.close()
        control?.let { retries.failed(it.codec, encoder.isStable) }
        handler.removeCallbacks(retry)
        handler.postDelayed(retry, EncoderRetries.DELAY_MILLIS)
    }

    private fun sync() {
        val control = control?.takeIf(LayerControl::active)
        if (stopped || control == null || retries.isWaiting) {
            return
        }
        val metrics = DisplayMetrics()
        @Suppress("DEPRECATION")
        displays.getDisplay(Display.DEFAULT_DISPLAY)?.getRealMetrics(metrics) ?: return
        val limits = requested.limitedBy(control.limits)
        val wanted = control.formatFor(metrics.widthPixels, metrics.heightPixels, limits)
        if (wanted == format) {
            encoder.setBitrate(limits.bitrate)
            return
        }
        format = null
        draw(null)
        val surface = encoder.open(wanted, limits.bitrate) ?: return fail()
        format = wanted
        handler.removeCallbacks(retry)
        val display = virtualDisplay
        if (display == null) {
            start(wanted.size, metrics.densityDpi, surface)
        } else {
            display.resize(wanted.size.width, wanted.size.height, metrics.densityDpi)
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
        const val SCREEN_LAYER = 0
    }
}
