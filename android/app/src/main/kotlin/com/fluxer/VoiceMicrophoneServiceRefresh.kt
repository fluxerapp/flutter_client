package com.fluxer

import android.Manifest
import android.app.Notification
import android.app.NotificationManager
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import com.hiennv.flutter_callkit_incoming.CallkitConstants
import com.hiennv.flutter_callkit_incoming.CallkitNotificationService
import com.hiennv.flutter_callkit_incoming.FlutterCallkitIncomingPlugin
import com.hiennv.flutter_callkit_incoming.getDataActiveCalls

private const val TIMER_RESTORE_MS = 1_000L

internal class VoiceMicrophoneServiceRefresh(
    private val isGranted: () -> Boolean,
    private val restart: () -> Unit,
) {
    private var active = false
    private var isCovered = true

    fun setActive(next: Boolean) {
        if (next && !active) {
            isCovered = isGranted()
        }
        active = next
    }

    fun onMicrophoneWanted() {
        if (!active || isCovered || !isGranted()) {
            return
        }
        isCovered = true
        restart()
    }
}

internal fun hasMicrophoneServiceAccess(context: Context): Boolean {
    return Build.VERSION.SDK_INT < Build.VERSION_CODES.R ||
        context.checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED
}

internal fun restartVoiceCallService(context: Context) {
    val call = getDataActiveCalls(context).firstOrNull { it.isAccepted } ?: return
    val bundle = call.toBundle()
    val hadTimer = showsCallTimer(context, bundle)
    try {
        CallkitNotificationService.startServiceWithAction(context, CallkitConstants.ACTION_CALL_START, bundle)
    } catch (_: RuntimeException) {
        return
    }
    if (hadTimer) {
        Handler(Looper.getMainLooper()).postDelayed(
            { restoreCallTimer(context, call.id, bundle) },
            TIMER_RESTORE_MS,
        )
    }
}

private fun showsCallTimer(context: Context, bundle: Bundle): Boolean {
    val id = bundle.getString(
        CallkitConstants.EXTRA_CALLKIT_CALLING_ID,
        bundle.getString(CallkitConstants.EXTRA_CALLKIT_ID, ""),
    ).hashCode()
    return context.getSystemService(NotificationManager::class.java).activeNotifications.any {
        it.id == id && it.notification.extras.getBoolean(Notification.EXTRA_SHOW_CHRONOMETER)
    }
}

private fun restoreCallTimer(context: Context, callId: String, bundle: Bundle) {
    if (getDataActiveCalls(context).none { it.id == callId && it.isAccepted }) {
        return
    }
    val shown = FlutterCallkitIncomingPlugin.getInstance()
        ?.getCallkitNotificationManager()
        ?.getOnGoingCallNotification(bundle, true) ?: return
    val notifications = context.getSystemService(NotificationManager::class.java)
    if (notifications.activeNotifications.none { it.id == shown.id }) {
        return
    }
    try {
        notifications.notify(shown.id, shown.notification)
    } catch (_: RuntimeException) {
    }
}
