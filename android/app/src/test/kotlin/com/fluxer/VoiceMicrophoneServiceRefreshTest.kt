package com.fluxer

import org.junit.Assert.assertEquals
import org.junit.Test

class VoiceMicrophoneServiceRefreshTest {
    private var granted = false
    private var restarts = 0
    private val refresh = VoiceMicrophoneServiceRefresh(
        isGranted = { granted },
        restart = { restarts++ },
    )

    @Test
    fun aLatePermissionRestartsTheServiceOnce() {
        refresh.setActive(true)
        refresh.onMicrophoneWanted()
        assertEquals(0, restarts)

        granted = true
        refresh.setActive(true)
        refresh.onMicrophoneWanted()
        refresh.onMicrophoneWanted()

        assertEquals(1, restarts)
    }

    @Test
    fun aCallThatStartedWithTheMicrophoneIsLeftAlone() {
        granted = true
        refresh.setActive(true)

        refresh.onMicrophoneWanted()

        assertEquals(0, restarts)
    }

    @Test
    fun nothingRestartsOutsideACall() {
        refresh.setActive(true)
        refresh.setActive(false)
        granted = true

        refresh.onMicrophoneWanted()

        assertEquals(0, restarts)
    }
}
