package com.fluxer.voice.pip

import android.app.PendingIntent
import android.app.RemoteAction
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.drawable.Icon
import androidx.core.content.ContextCompat
import com.fluxer.voice.NativePipAction
import com.fluxer.voice.NativePipActionKind
import com.fluxer.voice.R

internal class PipActions(
    private val context: Context,
    private val pressed: (NativePipActionKind) -> Unit,
) {
    private var listening = false

    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            NativePipActionKind.ofRaw(intent.getIntExtra(EXTRA_KIND, -1))?.let(pressed)
        }
    }

    fun listen(wanted: Boolean) {
        if (wanted == listening) {
            return
        }
        listening = wanted
        if (wanted) {
            ContextCompat.registerReceiver(
                context,
                receiver,
                IntentFilter(ACTION),
                ContextCompat.RECEIVER_NOT_EXPORTED,
            )
        } else {
            context.unregisterReceiver(receiver)
        }
    }

    fun build(actions: List<NativePipAction>): List<RemoteAction> = actions.map { action ->
        RemoteAction(
            Icon.createWithResource(context, iconOf(action.kind)),
            action.label,
            action.label,
            intentFor(action.kind),
        )
    }

    private fun intentFor(kind: NativePipActionKind): PendingIntent = PendingIntent.getBroadcast(
        context,
        kind.raw,
        Intent(ACTION).setPackage(context.packageName).putExtra(EXTRA_KIND, kind.raw),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    private fun iconOf(kind: NativePipActionKind): Int = when (kind) {
        NativePipActionKind.MUTE -> R.drawable.fluxer_pip_microphone
        NativePipActionKind.UNMUTE -> R.drawable.fluxer_pip_microphone_off
        NativePipActionKind.DEAFEN -> R.drawable.fluxer_pip_headphones
        NativePipActionKind.UNDEAFEN -> R.drawable.fluxer_pip_headphones_off
        NativePipActionKind.DISCONNECT -> R.drawable.fluxer_pip_hang_up
    }

    private companion object {
        const val ACTION = "com.fluxer.voice.PIP_ACTION"
        const val EXTRA_KIND = "kind"
    }
}
