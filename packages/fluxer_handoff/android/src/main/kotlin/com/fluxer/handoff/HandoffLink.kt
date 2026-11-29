package com.fluxer.handoff

import android.content.Intent
import java.net.URI
import java.net.URISyntaxException

object HandoffLink {
    const val EXTRA_PATH = "com.fluxer.handoff.PATH"
    const val EXTRA_INSTANCE_WEB_APP_BASE = "com.fluxer.handoff.INSTANCE_WEB_APP_BASE"

    private const val MAX_URL_LENGTH = 2048

    private val shareActions = setOf(
        Intent.ACTION_SEND,
        Intent.ACTION_SEND_MULTIPLE,
        Intent.ACTION_SENDTO,
    )

    fun webUrl(path: String?, instanceWebAppBase: String?): String? {
        if (path.isNullOrEmpty() || !path.startsWith("/") || path.startsWith("//")) {
            return null
        }
        if (instanceWebAppBase.isNullOrBlank()) {
            return null
        }
        val base = parse(instanceWebAppBase.trim()) ?: return null
        val scheme = base.scheme?.lowercase() ?: return null
        if (scheme != "https" && scheme != "http") {
            return null
        }
        val host = base.host
        if (host.isNullOrEmpty() || base.rawUserInfo != null) {
            return null
        }
        val port = if (base.port == -1) "" else ":${base.port}"
        val basePath = base.rawPath.orEmpty().trimEnd('/')
        val url = "$scheme://$host$port$basePath$path"
        if (url.length > MAX_URL_LENGTH || parse(url) == null) {
            return null
        }
        return url
    }

    fun adoptableUrl(
        hasData: Boolean,
        action: String?,
        flags: Int,
        path: String?,
        instanceWebAppBase: String?,
    ): String? {
        if (hasData || action in shareActions) {
            return null
        }
        if (flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) {
            return null
        }
        return webUrl(path, instanceWebAppBase)
    }

    private fun parse(value: String): URI? {
        return try {
            URI(value)
        } catch (_: URISyntaxException) {
            null
        }
    }
}
