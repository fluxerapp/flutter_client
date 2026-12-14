package com.fluxer

import android.app.HandoffActivityData
import android.app.HandoffActivityDataRequestInfo
import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import androidx.activity.OnBackPressedCallback
import androidx.annotation.RequiresApi
import androidx.core.content.ContextCompat
import com.fluxer.handoff.FluxerHandoff
import com.hiennv.flutter_callkit_incoming.CallkitEventCallback
import com.hiennv.flutter_callkit_incoming.FlutterCallkitIncomingPlugin
import com.ryanheise.audioservice.AudioServiceFragmentActivity
import com.ryanheise.audioservice.AudioServicePlugin
import io.flutter.embedding.android.FlutterActivityLaunchConfigs
import io.flutter.embedding.android.FlutterFragment
import io.flutter.embedding.android.TransparencyMode
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.renderer.FlutterUiDisplayListener

class MainActivity : AudioServiceFragmentActivity(), FlutterUiDisplayListener {
    private val imeEditingShortcutBridge = ImeEditingShortcutBridge()
    private val appLockBridge = AppLockBridge(this)

    private val callkitEventCallback = object : CallkitEventCallback {
        override fun onCallEvent(
            event: CallkitEventCallback.CallEvent,
            callData: Bundle,
        ) {}
    }

    private var restoredFromSavedState = false
    private var engineRanBeforeActivity = false
    private var launchCover: View? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        FluxerHandoff.adoptLaunchIntent(intent)
        if (deferOAuthDeepLinkToBrowser(intent)) {
            return
        }
        restoredFromSavedState = savedInstanceState != null
        engineRanBeforeActivity =
            FlutterEngineCache.getInstance().contains(AudioServicePlugin.getFlutterEngineId())
        registerBackToBackgroundFallback()
        super.onCreate(savedInstanceState)
        showLaunchCover()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            splashScreen.setOnExitAnimationListener { view ->
                view.animate()
                    .alpha(0f)
                    .setDuration(200L)
                    .withEndAction { view.remove() }
                    .start()
            }
        }
        FlutterCallkitIncomingPlugin.registerEventCallback(callkitEventCallback)
    }

    private fun registerBackToBackgroundFallback() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            return
        }
        onBackPressedDispatcher.addCallback(
            object : OnBackPressedCallback(true) {
                override fun handleOnBackPressed() {
                    moveTaskToBack(true)
                }
            },
        )
    }

    override fun onNewIntent(intent: Intent) {
        FluxerHandoff.adoptLaunchIntent(intent)
        if (deferOAuthDeepLinkToBrowser(intent)) {
            return
        }
        super.onNewIntent(intent)
    }

    override fun onStart() {
        super.onStart()
        MainEngineState.onActivityStarted()
    }

    override fun onPause() {
        appLockBridge.onPause()
        super.onPause()
    }

    override fun onStop() {
        MainEngineState.onActivityStopped()
        super.onStop()
    }

    override fun onDestroy() {
        FlutterCallkitIncomingPlugin.unregisterEventCallback(callkitEventCallback)
        super.onDestroy()
    }

    override fun createFlutterFragment(): FlutterFragment {
        return FlutterFragment.CachedEngineFragmentBuilder(
            MainFlutterFragment::class.java,
            requireNotNull(cachedEngineId),
        )
            .renderMode(renderMode)
            .transparencyMode(
                if (backgroundMode == FlutterActivityLaunchConfigs.BackgroundMode.opaque) {
                    TransparencyMode.opaque
                } else {
                    TransparencyMode.transparent
                },
            )
            .handleDeeplinking(shouldHandleDeeplinking())
            .shouldAttachEngineToActivity(shouldAttachEngineToActivity())
            .destroyEngineWithFragment(shouldDestroyEngineWithHost())
            .shouldDelayFirstAndroidViewDraw(false)
            .shouldAutomaticallyHandleOnBackPressed(true)
            .build()
    }

    @Throws(PackageManager.NameNotFoundException::class)
    override fun getMetaData(): Bundle? =
        packageManager
            .getActivityInfo(
                ComponentName(this, MainActivity::class.java),
                PackageManager.GET_META_DATA,
            ).metaData

    override fun onFlutterUiDisplayed() {
        val cover = launchCover ?: return
        launchCover = null
        cover.animate()
            .alpha(0f)
            .setDuration(LAUNCH_COVER_FADE_MS)
            .withEndAction { (cover.parent as? ViewGroup)?.removeView(cover) }
            .start()
    }

    override fun onFlutterUiNoLongerDisplayed() {}

    private fun showLaunchCover() {
        val cover =
            View(this).apply {
                background = ContextCompat.getDrawable(context, R.drawable.launch_background)
                importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
            }
        addContentView(
            cover,
            ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT,
            ),
        )
        launchCover = cover
    }

    @RequiresApi(Build.VERSION_CODES.CINNAMON_BUN)
    override fun onHandoffActivityDataRequested(
        handoffRequestInfo: HandoffActivityDataRequestInfo,
    ): HandoffActivityData = FluxerHandoff.buildActivityData(this)

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (imeEditingShortcutBridge.dispatch(event)) {
            return true
        }
        return super.dispatchKeyEvent(event)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val engineReused =
            engineRanBeforeActivity || MainEngineKeepAlive.isTracking(flutterEngine)
        MainEngineKeepAlive.attach(this, flutterEngine)
        BrowserLaunchBridge(applicationContext).register(flutterEngine)
        PhysicalKeyboardBridge(applicationContext).register(flutterEngine)
        VoiceTaskRemovedBridge(applicationContext).also { bridge ->
            bridge.register(flutterEngine)
            VoiceTaskRemovedRegistry.bridge = bridge
        }
        AppRestartBridge(this).register(flutterEngine)
        appLockBridge.register(flutterEngine)
        PlayAgeRangeBridge(this).register(flutterEngine)
        UploadKeepAliveBridge(applicationContext).register(flutterEngine)
        UnifiedPushBackgroundDeliveryBridge(this).register(flutterEngine)
        imeEditingShortcutBridge.register(flutterEngine)
        MeasureReporting.register(flutterEngine, application)
        val launchIntent = intent
        if (
            engineReused &&
            !restoredFromSavedState &&
            launchIntent != null &&
            NotificationLaunchIntent.isFreshTap(launchIntent.action, launchIntent.flags)
        ) {
            flutterEngine.activityControlSurface.onNewIntent(launchIntent)
        }
    }

    private fun deferOAuthDeepLinkToBrowser(intent: Intent?): Boolean {
        val browserUri = resolveOAuthBrowserUri(intent?.data) ?: return false
        val browserIntent = Intent(Intent.ACTION_VIEW, browserUri).apply {
            addCategory(Intent.CATEGORY_BROWSABLE)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK
        }
        startActivity(browserIntent)
        finish()
        return true
    }

    private fun resolveOAuthBrowserUri(uri: Uri?): Uri? {
        if (uri == null) {
            return null
        }
        val path = uri.path ?: return null
        if (!path.startsWith(OAUTH_PATH_PREFIX)) {
            return null
        }
        return when (uri.scheme) {
            "https" -> {
                if (uri.host in OFFICIAL_APP_LINK_HOSTS) uri else null
            }
            else -> null
        }
    }

    private companion object {
        const val OAUTH_PATH_PREFIX = "/oauth2/"
        const val LAUNCH_COVER_FADE_MS = 150L

        val OFFICIAL_APP_LINK_HOSTS = setOf(
            "web.fluxer.app",
            "web.canary.fluxer.app",
            "web.fluxer.com",
            "web.canary.fluxer.com",
            "fluxer.gg",
        )
    }
}
