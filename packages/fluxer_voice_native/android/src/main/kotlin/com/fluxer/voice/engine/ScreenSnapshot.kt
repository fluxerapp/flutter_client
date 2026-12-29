package com.fluxer.voice.engine

import android.graphics.Bitmap
import android.graphics.PixelFormat
import android.media.Image
import android.media.ImageReader
import android.os.Handler
import android.view.Surface
import java.nio.ByteBuffer
import kotlin.math.max

internal class ScreenSnapshot(
    size: VideoSize,
    private val maxLongEdge: Int,
    private val handler: Handler,
    private val released: () -> Unit,
    private val finished: (VideoSnapshot?) -> Unit,
) {
    private val reader = ImageReader.newInstance(size.width, size.height, PixelFormat.RGBA_8888, 1)
    private val expire = Runnable(::cancel)
    private var done = false

    val surface: Surface = reader.surface

    init {
        reader.setOnImageAvailableListener({ read() }, handler)
        handler.postDelayed(expire, TIMEOUT_MILLIS)
    }

    fun cancel() {
        if (!done) {
            finish(null)
        }
    }

    private fun read() {
        if (!done) {
            finish(reader.acquireNextImage())
        }
    }

    private fun finish(image: Image?) {
        done = true
        handler.removeCallbacks(expire)
        released()
        val snapshot =
            try {
                image?.use { it.snapshot(maxLongEdge) }
            } catch (_: RuntimeException) {
                null
            }
        reader.close()
        finished(snapshot)
    }

    private companion object {
        const val TIMEOUT_MILLIS = 1_000L
    }
}

private fun Image.snapshot(maxLongEdge: Int): VideoSnapshot {
    val plane = planes[0]
    val padded =
        Bitmap.createBitmap(
            plane.rowStride / plane.pixelStride,
            height,
            Bitmap.Config.ARGB_8888,
        )
    padded.setHasAlpha(false)
    val pixels = ByteBuffer.allocateDirect(plane.rowStride * height).put(plane.buffer)
    padded.copyPixelsFromBuffer(pixels.rewind())
    val size = snapshotSize(width, height, maxLongEdge)
    val scaled = Bitmap.createBitmap(padded, 0, 0, width, height).scaledDownTo(size)
    val output = ByteArray(size.width * size.height * BYTES_PER_PIXEL)
    scaled.copyPixelsToBuffer(ByteBuffer.wrap(output))
    return VideoSnapshot(
        width = size.width.toLong(),
        height = size.height.toLong(),
        rotation = 0,
        pixels = output,
    )
}

private fun Bitmap.scaledDownTo(size: VideoSize): Bitmap {
    var current = this
    while (current.width > size.width || current.height > size.height) {
        current =
            Bitmap.createScaledBitmap(
                current,
                max(size.width, current.width / 2),
                max(size.height, current.height / 2),
                true,
            )
    }
    return current
}
