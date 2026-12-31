package com.fluxer.voice

import android.media.MediaRecorder
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class RecordingMatchTest {
    private val other = recording(session = 7)
    private val own = recording(session = 9, source = MediaRecorder.AudioSource.MIC)

    private fun recording(session: Int, source: Int = MediaRecorder.AudioSource.VOICE_COMMUNICATION) =
        RecordingInfo(source = source, session = session, silenced = false, deviceType = null)

    @Test
    fun theKnownSessionWinsOverAnotherApp() {
        assertEquals(own, selectVoiceRecording(listOf(other, own), session = 9))
    }

    @Test
    fun withoutAKnownSessionTheFirstVoiceRecordingIsUsed() {
        assertEquals(other, selectVoiceRecording(listOf(own, other), session = null))
        assertEquals(other, selectVoiceRecording(listOf(own, other), session = 1))
        assertEquals(own, selectVoiceRecording(listOf(own), session = null))
        assertNull(selectVoiceRecording(emptyList(), session = 9))
    }
}
