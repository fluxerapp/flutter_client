package com.fluxer

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.PluginRegistry
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class BackgroundPluginRegistryTest {
    private class KeptPlugin : FlutterPlugin {
        override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

        override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
    }

    private class DroppedPlugin : FlutterPlugin {
        override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

        override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
    }

    private class RecordingRegistry : PluginRegistry {
        val added = mutableListOf<FlutterPlugin>()

        override fun add(plugin: FlutterPlugin) {
            added.add(plugin)
        }

        override fun add(plugins: Set<FlutterPlugin>) {
            added.addAll(plugins)
        }

        override fun has(pluginClass: Class<out FlutterPlugin>): Boolean =
            added.any { pluginClass.isInstance(it) }

        override fun get(pluginClass: Class<out FlutterPlugin>): FlutterPlugin? =
            added.firstOrNull { pluginClass.isInstance(it) }

        override fun remove(pluginClass: Class<out FlutterPlugin>) {
            added.removeAll { pluginClass.isInstance(it) }
        }

        override fun remove(pluginClasses: Set<Class<out FlutterPlugin>>) {
            pluginClasses.forEach { remove(it) }
        }

        override fun removeAll() {
            added.clear()
        }
    }

    private val excluded: Set<Class<out FlutterPlugin>> = setOf(DroppedPlugin::class.java)

    @Test
    fun skipsExcludedPlugins() {
        val recording = RecordingRegistry()
        val registry = BackgroundPluginRegistry(recording, excluded)

        registry.add(DroppedPlugin())
        registry.add(KeptPlugin())

        assertEquals(1, recording.added.size)
        assertTrue(recording.added.single() is KeptPlugin)
    }

    @Test
    fun skipsExcludedPluginsAddedTogether() {
        val recording = RecordingRegistry()
        val registry = BackgroundPluginRegistry(recording, excluded)

        registry.add(setOf(DroppedPlugin(), KeptPlugin()))

        assertEquals(1, recording.added.size)
        assertTrue(registry.has(KeptPlugin::class.java))
    }
}
