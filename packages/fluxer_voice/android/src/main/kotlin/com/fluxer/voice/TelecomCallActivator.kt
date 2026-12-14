package com.fluxer.voice

import android.os.Build
import android.os.Handler
import android.telecom.Connection
import com.hiennv.flutter_callkit_incoming.CallkitConnection

private const val ACTIVATE_POLL_MS = 100L
private const val ACTIVATE_TIMEOUT_MS = 3_000L

internal class TelecomCallActivator(
    private val handler: Handler,
    private val find: (String) -> CallkitConnection? = { CallkitConnection.find(it) },
    private val log: (String) -> Unit = {},
) {
    fun ensureActive(callId: String, onResult: (NativeTelecomCallStatus) -> Unit) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            onResult(NativeTelecomCallStatus.MISSING)
            return
        }
        attempt(callId, 0L, onResult)
    }

    private fun attempt(callId: String, waitedMs: Long, onResult: (NativeTelecomCallStatus) -> Unit) {
        val connection = find(callId)
        if (connection == null) {
            if (waitedMs >= ACTIVATE_TIMEOUT_MS) {
                log("telecom activate id=$callId missing")
                onResult(NativeTelecomCallStatus.MISSING)
                return
            }
            handler.postDelayed({ attempt(callId, waitedMs + ACTIVATE_POLL_MS, onResult) }, ACTIVATE_POLL_MS)
            return
        }
        val before = connection.state
        if (before == Connection.STATE_ACTIVE || before == Connection.STATE_HOLDING) {
            onResult(NativeTelecomCallStatus.ACTIVE)
            return
        }
        if (before == Connection.STATE_DISCONNECTED) {
            log("telecom activate id=$callId disconnected")
            onResult(NativeTelecomCallStatus.INACTIVE)
            return
        }
        connection.markAccepted()
        val after = connection.state
        log(
            "telecom activate id=$callId waited=${waitedMs}ms " +
                "${Connection.stateToString(before)}->${Connection.stateToString(after)}",
        )
        onResult(
            if (after == Connection.STATE_ACTIVE) {
                NativeTelecomCallStatus.ACTIVE
            } else {
                NativeTelecomCallStatus.INACTIVE
            },
        )
    }
}
