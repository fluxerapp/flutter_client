package com.fluxer

import android.app.ActivityManager
import android.app.ApplicationExitInfo
import android.content.Context
import android.os.Build
import androidx.annotation.RequiresApi
import sh.measure.android.Measure
import sh.measure.android.attributes.AttributesBuilder
import java.io.ByteArrayOutputStream
import kotlin.concurrent.thread

internal class NativeCrashException(message: String) : RuntimeException(message)

object NativeCrashReporter {
    private const val PREFERENCES_NAME = "fluxer_native_crash_reporter"
    private const val LAST_EXIT_TIMESTAMP_KEY = "last_exit_timestamp"
    private const val MAX_TOMBSTONE_BYTES = 8 * 1024 * 1024
    private const val SOURCE = "native_crash"

    fun skipPending(context: Context) {
        preferences(context)
            .edit()
            .putLong(LAST_EXIT_TIMESTAMP_KEY, System.currentTimeMillis())
            .apply()
    }

    fun reportPending(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            return
        }
        val appContext = context.applicationContext
        thread(name = "FluxerNativeCrashReporter", isDaemon = true) {
            runCatching { reportPendingExits(appContext) }
        }
    }

    @RequiresApi(Build.VERSION_CODES.R)
    private fun reportPendingExits(context: Context) {
        val activityManager = context.getSystemService(ActivityManager::class.java) ?: return
        val exits = activityManager.getHistoricalProcessExitReasons(context.packageName, 0, 0)
        if (exits.isEmpty()) {
            return
        }
        val preferences = preferences(context)
        val lastReported = preferences.getLong(LAST_EXIT_TIMESTAMP_KEY, 0L)
        exits
            .filter {
                it.timestamp > lastReported &&
                    it.reason == ApplicationExitInfo.REASON_CRASH_NATIVE
            }.sortedBy { it.timestamp }
            .forEach { report(it) }
        preferences
            .edit()
            .putLong(LAST_EXIT_TIMESTAMP_KEY, maxOf(lastReported, exits.maxOf { it.timestamp }))
            .apply()
    }

    @RequiresApi(Build.VERSION_CODES.R)
    private fun report(exit: ApplicationExitInfo) {
        val tombstone = readTombstone(exit)
        val error = NativeCrashException(nativeCrashMessage(tombstone, exit.status, exit.description))
        error.stackTrace = nativeCrashStackTrace(tombstone)
        val attributes =
            AttributesBuilder()
                .put("exception.source", SOURCE)
                .put("native_crash.timestamp", exit.timestamp)
                .put("native_crash.pid", exit.pid)
                .put("native_crash.importance", exit.importance)
                .put("native_crash.has_tombstone", tombstone != null)
        tombstone?.threadName?.trim()?.takeIf { it.isNotEmpty() }?.let {
            attributes.put("native_crash.thread", FluxerNativeMeasure.scrubAttribute(it))
        }
        Measure.trackHandledException(error, attributes.build())
    }

    @RequiresApi(Build.VERSION_CODES.R)
    private fun readTombstone(exit: ApplicationExitInfo): NativeTombstone? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
            return null
        }
        val bytes =
            runCatching {
                exit.traceInputStream?.use { stream ->
                    val output = ByteArrayOutputStream()
                    val chunk = ByteArray(64 * 1024)
                    while (output.size() < MAX_TOMBSTONE_BYTES) {
                        val limit = minOf(chunk.size, MAX_TOMBSTONE_BYTES - output.size())
                        val read = stream.read(chunk, 0, limit)
                        if (read < 0) {
                            break
                        }
                        output.write(chunk, 0, read)
                    }
                    output.toByteArray()
                }
            }.getOrNull() ?: return null
        return parseTombstone(bytes)
    }

    private fun preferences(context: Context) =
        context.getSharedPreferences(PREFERENCES_NAME, Context.MODE_PRIVATE)
}
