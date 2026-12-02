package com.fluxer

import android.content.Context
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.PluginRegistry

internal val FOREGROUND_ONLY_PLUGINS =
    setOf(
        "com.ryanheise.audioservice.AudioServicePlugin",
        "com.cloudwebrtc.webrtc.FlutterWebRTCPlugin",
        "io.livekit.plugin.LiveKitPlugin",
    )

internal class BackgroundPluginRegistry(
    private val registry: PluginRegistry,
    private val excluded: Set<String> = FOREGROUND_ONLY_PLUGINS,
) : PluginRegistry by registry {
    override fun add(plugin: FlutterPlugin) {
        if (allows(plugin)) {
            registry.add(plugin)
        }
    }

    override fun add(plugins: Set<FlutterPlugin>) {
        registry.add(plugins.filterTo(HashSet()) { allows(it) })
    }

    private fun allows(plugin: FlutterPlugin): Boolean = plugin.javaClass.name !in excluded
}

internal class BackgroundFlutterEngine(context: Context) :
    FlutterEngine(context, null, false) {
    override fun getPlugins(): PluginRegistry = BackgroundPluginRegistry(super.getPlugins())
}
