package com.fluxer.voice.engine

internal class CaptureArea {
    private var reported: VideoSize? = null
    private var content: VideoSize? = null

    fun report(
        width: Int,
        height: Int,
    ) {
        reported = VideoSize(width, height).takeIf { width > 0 && height > 0 }
    }

    fun settle(display: VideoSize) {
        content = reported.takeIf { it != display }
    }

    fun sizeOn(display: VideoSize): VideoSize = content ?: display
}
