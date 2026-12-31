package com.fluxer.voice.engine

import android.os.Handler
import org.webrtc.EglBase
import org.webrtc.VideoFrame
import java.util.concurrent.TimeUnit

internal class LayerCapture(
    private var control: LayerControl,
    private val handler: Handler,
    private val renderer: FrameRenderer,
    output: (EncodedFrame) -> Unit,
    codecFailed: (VideoCodec) -> Unit,
) {
    private val encoder = VideoEncoder(control.layer, repeatsStillPicture = false, output) { handler.post(::fail) }
    private var target: EglBase? = null
    private var format: EncoderFormat? = null
    private var lastFrameNanos: Long? = null
    private val retries = EncoderRetries(codecFailed = codecFailed)

    val isActive: Boolean
        get() = control.active

    fun apply(next: LayerControl) {
        if (next.codec != control.codec) {
            retries.reset()
        }
        control = next
        if (!next.active) {
            close()
        } else if (next.keyframe) {
            encoder.requestKeyframe()
        }
    }

    fun requestKeyframe() = encoder.requestKeyframe()

    fun encode(
        frame: VideoFrame,
        requested: EncoderLimits,
    ) {
        if (!control.active || retries.isWaiting) {
            return
        }
        try {
            draw(frame, requested.limitedBy(control.limits))
        } catch (_: RuntimeException) {
            fail()
        }
    }

    fun release() {
        close()
        encoder.release()
    }

    private fun draw(
        frame: VideoFrame,
        limits: EncoderLimits,
    ) {
        val wanted = control.formatFor(frame.rotatedWidth, frame.rotatedHeight, limits)
        if (!isDue(frame.timestampNs, wanted.framerate)) {
            return
        }
        if (wanted != format) {
            open(wanted, limits.bitrate)
        } else {
            encoder.setBitrate(limits.bitrate)
        }
        val target = target ?: return
        lastFrameNanos = frame.timestampNs
        encoder.markSubmitted(frame.timestampNs)
        renderer.draw(target, frame, wanted.size)
    }

    private fun isDue(
        nanos: Long,
        framerate: Int,
    ): Boolean {
        val last = lastFrameNanos ?: return true
        if (nanos <= last) {
            return true
        }
        return nanos - last >= TimeUnit.SECONDS.toNanos(1) / framerate * 9 / 10
    }

    private fun open(
        wanted: EncoderFormat,
        bitrate: Int,
    ) {
        close()
        val surface = encoder.open(wanted, bitrate) ?: return fail()
        target = renderer.open(surface)
        format = wanted
    }

    private fun fail() {
        close()
        retries.failed(control.codec, encoder.isStable, encoder.wasShort)
    }

    private fun close() {
        target?.let(renderer::close)
        target = null
        encoder.close()
        format = null
    }
}
