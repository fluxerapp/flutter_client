package com.fluxer.voice.engine

import com.cloudwebrtc.webrtc.FlutterWebRTCPlugin
import com.cloudwebrtc.webrtc.video.LocalVideoTrack
import org.webrtc.VideoFrame
import org.webrtc.VideoSink
import org.webrtc.VideoTrack
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.concurrent.thread

internal class TrackSnapshot private constructor(
    private val track: VideoTrack,
    private val maxLongEdge: Int,
    private val finished: (TrackSnapshot, VideoSnapshot?) -> Unit,
) : VideoSink {
    private val taken = AtomicBoolean()

    init {
        track.addSink(this)
    }

    override fun onFrame(frame: VideoFrame) {
        if (!taken.compareAndSet(false, true)) {
            return
        }
        val rotation = frame.rotation
        val image =
            try {
                frame.scaled(maxLongEdge)
            } catch (_: RuntimeException) {
                null
            }
        thread(name = "fluxer-voice-snapshot") {
            finished(this, image?.snapshot(rotation))
        }
    }

    fun cancel() {
        if (taken.compareAndSet(false, true)) {
            finished(this, null)
        }
    }

    fun close() = track.removeSink(this)

    companion object {
        fun take(
            trackId: String,
            maxLongEdge: Int,
            finished: (TrackSnapshot, VideoSnapshot?) -> Unit,
        ): TrackSnapshot? {
            val local = FlutterWebRTCPlugin.sharedSingleton?.getLocalTrack(trackId)
            val track = (local as? LocalVideoTrack)?.track as? VideoTrack ?: return null
            return TrackSnapshot(track, maxLongEdge, finished)
        }
    }
}

private fun VideoFrame.scaled(maxLongEdge: Int): VideoFrame.I420Buffer? {
    val size = snapshotSize(buffer.width, buffer.height, maxLongEdge)
    val scaled = buffer.cropAndScale(0, 0, buffer.width, buffer.height, size.width, size.height)
    try {
        return scaled.toI420()
    } finally {
        scaled.release()
    }
}

private fun VideoFrame.I420Buffer.snapshot(rotation: Int): VideoSnapshot {
    try {
        val size = VideoSize(width, height)
        return VideoSnapshot(
            width = size.width.toLong(),
            height = size.height.toLong(),
            rotation = rotation.toLong(),
            pixels =
                rgbaOf(
                    size,
                    y = Plane(dataY, strideY),
                    u = Plane(dataU, strideU),
                    v = Plane(dataV, strideV),
                ),
        )
    } finally {
        release()
    }
}
