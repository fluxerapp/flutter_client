package com.fluxer

import android.content.Context
import com.cloudwebrtc.webrtc.FlutterWebRTCPlugin
import com.ryanheise.audioservice.AudioServicePlugin
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.PluginRegistry
import io.livekit.plugin.LiveKitPlugin

internal val FOREGROUND_ONLY_PLUGINS: Set<Class<out FlutterPlugin>> =
    setOf(
        AudioServicePlugin::class.java,
        FlutterWebRTCPlugin::class.java,
        LiveKitPlugin::class.java,
    )

internal class BackgroundPluginRegistry(
    private val registry: PluginRegistry,
    private val excluded: Set<Class<out FlutterPlugin>> = FOREGROUND_ONLY_PLUGINS,
) : PluginRegistry by registry {
    override fun add(plugin: FlutterPlugin) {
        if (allows(plugin)) {
            registry.add(plugin)
        }
    }

    override fun add(plugins: Set<FlutterPlugin>) {
        registry.add(plugins.filterTo(HashSet()) { allows(it) })
    }

    private fun allows(plugin: FlutterPlugin): Boolean = plugin.javaClass !in excluded
}

internal class BackgroundFlutterEngine(context: Context) :
    FlutterEngine(context, null, false) {
    override fun getPlugins(): PluginRegistry = BackgroundPluginRegistry(super.getPlugins())
}
