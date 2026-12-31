package com.fluxer.voice.screenshare

import java.util.concurrent.CopyOnWriteArraySet

object ScreenShareLoss {
    val listeners = CopyOnWriteArraySet<() -> Unit>()

    internal fun report() = listeners.forEach { it() }
}
