package com.fluxer.voice

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.telecom.Connection
import android.telecom.DisconnectCause
import com.hiennv.flutter_callkit_incoming.CallkitConnection
import com.hiennv.flutter_callkit_incoming.CallkitConstants
import com.hiennv.flutter_callkit_incoming.CallkitIncomingBroadcastReceiver
import com.hiennv.flutter_callkit_incoming.FlutterCallkitIncomingPlugin
import com.hiennv.flutter_callkit_incoming.getDataActiveCalls

private const val HANG_UP_MIN_ACTIVE_MS = 5_000L
private const val HANG_UP_HOLD_QUIET_MS = 5_000L
private const val HANG_UP_CALL_QUIET_MS = 5_000L
private const val HANG_UP_CHANGE_QUIET_MS = 3_000L

internal enum class HangUpVerdict {
    UserHungUp,
    OtherCause,
    ExternalCall,
    Held,
    NotActiveLongEnough,
    RouteChanging,
    NoHangUpDevice,
}

internal data class EndedTelecomCall(
    val callId: String,
    val cause: Int?,
    val activeForMs: Long?,
    val sinceHeldMs: Long?,
    val wasHolding: Boolean,
)

internal data class HangUpSurroundings(
    val externalCall: Boolean,
    val sinceExternalCallMs: Long,
    val sinceRouteChangeMs: Long,
    val hasHangUpDevice: Boolean,
)

internal fun hangUpVerdict(ended: EndedTelecomCall, around: HangUpSurroundings): HangUpVerdict {
    return when {
        ended.cause != DisconnectCause.LOCAL -> HangUpVerdict.OtherCause
        around.externalCall || around.sinceExternalCallMs < HANG_UP_CALL_QUIET_MS -> HangUpVerdict.ExternalCall
        ended.wasHolding || (ended.sinceHeldMs ?: Long.MAX_VALUE) < HANG_UP_HOLD_QUIET_MS -> HangUpVerdict.Held
        (ended.activeForMs ?: 0L) < HANG_UP_MIN_ACTIVE_MS -> HangUpVerdict.NotActiveLongEnough
        around.sinceRouteChangeMs < HANG_UP_CHANGE_QUIET_MS -> HangUpVerdict.RouteChanging
        !around.hasHangUpDevice -> HangUpVerdict.NoHangUpDevice
        else -> HangUpVerdict.UserHungUp
    }
}

internal class TelecomCallTracker {
    private class Observed(val connection: CallkitConnection) {
        var activeSince: Long? = null
        var heldAt: Long? = null
        var isHolding = false

        fun observe(now: Long) {
            val state = connection.state
            isHolding = state == Connection.STATE_HOLDING
            if (isHolding) {
                heldAt = now
            }
            activeSince = if (state == Connection.STATE_ACTIVE) activeSince ?: now else null
        }
    }

    private var tracked: List<Observed> = emptyList()

    fun update(current: List<CallkitConnection>, now: Long): List<EndedTelecomCall> {
        val previous = tracked
        tracked = current.map { connection ->
            (previous.firstOrNull { it.connection === connection } ?: Observed(connection)).also { it.observe(now) }
        }
        return previous.filter { old -> current.none { it.callId == old.connection.callId } }.map { old ->
            EndedTelecomCall(
                callId = old.connection.callId,
                cause = old.connection.disconnectCause?.code,
                activeForMs = old.activeSince?.let { now - it },
                sinceHeldMs = old.heldAt?.let { now - it },
                wasHolding = old.isHolding,
            )
        }
    }

    fun reset() {
        tracked = emptyList()
    }
}

internal class TelecomCallReporter(
    private val context: Context,
    private val handler: Handler = Handler(Looper.getMainLooper()),
    private val sendEvent: (String, Map<String, Any?>) -> Unit = FlutterCallkitIncomingPlugin::sendEvent,
) {
    fun hungUp(callId: String) {
        handler.post {
            val call = getDataActiveCalls(context).firstOrNull { it.id == callId && it.isAccepted }
            if (call != null && CallkitConnection.find(callId) == null) {
                context.sendBroadcast(CallkitIncomingBroadcastReceiver.getIntentEnded(context, call.toBundle()))
            }
        }
    }

    fun holdOver(callId: String) {
        handler.post {
            if (CallkitConnection.find(callId) == null) {
                sendEvent(CallkitConstants.ACTION_CALL_TOGGLE_HOLD, mapOf("id" to callId, "isOnHold" to false))
            }
        }
    }
}
