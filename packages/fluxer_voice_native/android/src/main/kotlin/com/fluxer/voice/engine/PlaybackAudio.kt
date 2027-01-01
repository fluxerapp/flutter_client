package com.fluxer.voice.engine

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioPlaybackCaptureConfiguration
import android.media.AudioRecord
import android.media.projection.MediaProjection
import android.os.Build
import android.os.Process
import androidx.annotation.RequiresApi
import kotlin.concurrent.thread

@RequiresApi(Build.VERSION_CODES.Q)
internal class PlaybackAudio private constructor(
    private val record: AudioRecord,
    private val output: (FloatArray, Int) -> Unit,
) {
    @Volatile private var running = true

    private val reader = thread(name = "fluxer-voice-shared-audio") { read() }

    fun stop() {
        running = false
        try {
            record.stop()
        } catch (_: IllegalStateException) {
        }
        reader.join(STOP_TIMEOUT_MILLIS)
        record.release()
    }

    private fun read() {
        Process.setThreadPriority(Process.THREAD_PRIORITY_AUDIO)
        val samples = FloatArray(FRAMES_PER_READ * CHANNELS)
        while (running) {
            val read = record.read(samples, 0, samples.size, AudioRecord.READ_BLOCKING)
            if (read <= 0) {
                return
            }
            output(samples, read / CHANNELS)
        }
    }

    companion object {
        const val CHANNELS = 2
        private const val SAMPLE_RATE = 48_000
        private const val FRAMES_PER_READ = 960
        private const val BUFFER_BYTES = FRAMES_PER_READ * CHANNELS * Float.SIZE_BYTES * 8
        private const val STOP_TIMEOUT_MILLIS = 500L

        fun start(
            context: Context,
            projection: MediaProjection,
            output: (FloatArray, Int) -> Unit,
        ): PlaybackAudio? {
            val granted = context.checkSelfPermission(Manifest.permission.RECORD_AUDIO)
            if (granted != PackageManager.PERMISSION_GRANTED) {
                return null
            }
            val configuration =
                AudioPlaybackCaptureConfiguration
                    .Builder(projection)
                    .addMatchingUsage(AudioAttributes.USAGE_MEDIA)
                    .addMatchingUsage(AudioAttributes.USAGE_GAME)
                    .addMatchingUsage(AudioAttributes.USAGE_UNKNOWN)
                    .excludeUid(Process.myUid())
                    .build()
            val format =
                AudioFormat
                    .Builder()
                    .setEncoding(AudioFormat.ENCODING_PCM_FLOAT)
                    .setSampleRate(SAMPLE_RATE)
                    .setChannelMask(AudioFormat.CHANNEL_IN_STEREO)
                    .build()
            return try {
                val record =
                    AudioRecord
                        .Builder()
                        .setAudioFormat(format)
                        .setBufferSizeInBytes(BUFFER_BYTES)
                        .setAudioPlaybackCaptureConfig(configuration)
                        .build()
                record.startRecording()
                PlaybackAudio(record, output)
            } catch (_: SecurityException) {
                null
            } catch (_: UnsupportedOperationException) {
                null
            } catch (_: IllegalStateException) {
                null
            }
        }
    }
}
