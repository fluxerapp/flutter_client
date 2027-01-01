package com.fluxer.voice

import android.media.MediaRecorder

internal data class RecordingInfo(
    val source: Int,
    val session: Int,
    val silenced: Boolean,
    val deviceType: Int?,
)

internal fun selectVoiceRecording(recordings: List<RecordingInfo>, session: Int?): RecordingInfo? {
    return recordings.firstOrNull { session != null && it.session == session }
        ?: recordings.firstOrNull { it.source == MediaRecorder.AudioSource.VOICE_COMMUNICATION }
        ?: recordings.firstOrNull()
}
