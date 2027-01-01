package com.fluxer.voice.engine

import android.view.Surface
import com.cloudwebrtc.webrtc.utils.EglUtils
import org.webrtc.EglBase
import org.webrtc.GlRectDrawer
import org.webrtc.VideoFrame
import org.webrtc.VideoFrameDrawer

internal class FrameRenderer {
    private val targets = mutableSetOf<EglBase>()
    private var connection: EglBase.EglConnection? = null
    private var drawer: GlRectDrawer? = null
    private var frameDrawer: VideoFrameDrawer? = null

    fun open(surface: Surface): EglBase {
        val shared =
            connection ?: EglBase.EglConnection
                .create(EglUtils.getRootEglBaseContext(), EglBase.CONFIG_RECORDABLE)
                .also { connection = it }
        val target = EglBase.create(shared)
        targets.add(target)
        try {
            target.createSurface(surface)
            target.makeCurrent()
        } catch (error: RuntimeException) {
            close(target)
            throw error
        }
        return target
    }

    fun draw(
        target: EglBase,
        frame: VideoFrame,
        size: VideoSize,
    ) {
        target.makeCurrent()
        val drawer = drawer ?: GlRectDrawer().also { drawer = it }
        val frameDrawer = frameDrawer ?: VideoFrameDrawer().also { frameDrawer = it }
        frameDrawer.drawFrame(frame, drawer, null, 0, 0, size.width, size.height)
        target.swapBuffers(frame.timestampNs)
    }

    fun close(target: EglBase) {
        if (!targets.remove(target)) {
            return
        }
        val last = targets.isEmpty()
        quietly {
            if (last) {
                target.makeCurrent()
                frameDrawer?.release()
                drawer?.release()
            }
        }
        quietly(target::release)
        if (last) {
            quietly { connection?.release() }
            connection = null
            drawer = null
            frameDrawer = null
        }
    }

    private fun quietly(action: () -> Unit) {
        try {
            action()
        } catch (_: RuntimeException) {
        }
    }
}
