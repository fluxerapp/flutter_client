package com.fluxer.handoff

import android.app.Activity
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding

class FluxerHandoffPlugin : FlutterPlugin, ActivityAware, HandoffHostApi {
    private var activity: Activity? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        HandoffHostApi.setUp(binding.binaryMessenger, this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        HandoffHostApi.setUp(binding.binaryMessenger, null)
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        attach(binding.activity)
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        attach(binding.activity)
    }

    override fun onDetachedFromActivityForConfigChanges() {
        activity = null
    }

    override fun onDetachedFromActivity() {
        activity = null
    }

    override fun setHandoffTarget(target: HandoffTarget?) {
        FluxerHandoff.updateTarget(target?.path, target?.instanceWebAppBase)
        activity?.let(FluxerHandoff::apply)
    }

    private fun attach(activity: Activity) {
        this.activity = activity
        FluxerHandoff.apply(activity)
    }
}
