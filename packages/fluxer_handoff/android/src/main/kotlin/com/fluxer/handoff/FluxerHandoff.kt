package com.fluxer.handoff

import android.app.Activity
import android.app.HandoffActivityData
import android.app.HandoffActivityParams
import android.content.ComponentName
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PersistableBundle
import androidx.annotation.RequiresApi

object FluxerHandoff {
    private class Target(
        val path: String,
        val instanceWebAppBase: String,
        val url: String,
    )

    @Volatile
    private var target: Target? = null

    internal fun updateTarget(path: String?, instanceWebAppBase: String?) {
        target = if (path == null || instanceWebAppBase == null) {
            null
        } else {
            HandoffLink.webUrl(path, instanceWebAppBase)?.let { Target(path, instanceWebAppBase, it) }
        }
    }

    internal fun apply(activity: Activity) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.CINNAMON_BUN) {
            return
        }
        val enabled = target != null
        if (!enabled && !activity.isHandoffEnabled) {
            return
        }
        activity.setHandoffEnabled(
            enabled,
            HandoffActivityParams.Builder()
                .setAllowHandoffWithoutPackageInstalled(true)
                .build(),
        )
    }

    @RequiresApi(Build.VERSION_CODES.CINNAMON_BUN)
    @JvmStatic
    fun buildActivityData(activity: Activity): HandoffActivityData {
        val component = ComponentName(activity, activity.javaClass)
        val current = target ?: return HandoffActivityData.Builder(component).build()
        val extras = PersistableBundle().apply {
            putString(HandoffLink.EXTRA_PATH, current.path)
            putString(HandoffLink.EXTRA_INSTANCE_WEB_APP_BASE, current.instanceWebAppBase)
        }
        return HandoffActivityData.Builder(component)
            .setExtras(extras)
            .setFallbackUri(Uri.parse(current.url))
            .build()
    }

    @JvmStatic
    fun adoptLaunchIntent(intent: Intent?) {
        intent ?: return
        val url = HandoffLink.adoptableUrl(
            hasData = intent.data != null,
            action = intent.action,
            flags = intent.flags,
            path = intent.getStringExtra(HandoffLink.EXTRA_PATH),
            instanceWebAppBase = intent.getStringExtra(HandoffLink.EXTRA_INSTANCE_WEB_APP_BASE),
        ) ?: return
        intent.removeExtra(HandoffLink.EXTRA_PATH)
        intent.removeExtra(HandoffLink.EXTRA_INSTANCE_WEB_APP_BASE)
        intent.action = Intent.ACTION_VIEW
        intent.data = Uri.parse(url)
    }
}
