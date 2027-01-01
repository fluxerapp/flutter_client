package com.fluxer.voice.engine

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.media.projection.MediaProjectionConfig
import android.media.projection.MediaProjectionManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.PluginRegistry
import io.flutter.view.TextureRegistry
import java.util.concurrent.ConcurrentHashMap
import kotlin.concurrent.thread

class FluxerVoiceNativePlugin :
    FlutterPlugin,
    ActivityAware,
    EngineHostApi,
    PluginRegistry.ActivityResultListener,
    EngineLibrary.Listener {
    private class ActiveCapture(
        @Volatile var connection: Int,
    ) {
        lateinit var capture: Capture
    }

    private val main = Handler(Looper.getMainLooper())
    private val views = ConcurrentHashMap<Long, VideoView>()
    private val captures = ConcurrentHashMap<Int, ActiveCapture>()
    private val displayGrid = DisplayGrid()
    private lateinit var context: Context
    private lateinit var textures: TextureRegistry
    private lateinit var events: EngineFlutterApi
    private val microphoneSession: (Int) -> Unit = { events.onMicrophoneSession(it.toLong()) {} }
    private var activity: ActivityPluginBinding? = null
    private var library: EngineLibrary? = null
    private var trackSnapshot: TrackSnapshot? = null
    private var screenConsent: Intent? = null
    private var consentCallback: ((Result<Boolean>) -> Unit)? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        textures = binding.textureRegistry
        events = EngineFlutterApi(binding.binaryMessenger)
        EngineHostApi.setUp(binding.binaryMessenger, this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        EngineHostApi.setUp(binding.binaryMessenger, null)
        library?.retire()
        detach()
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding
        binding.addActivityResultListener(this)
    }

    override fun onDetachedFromActivity() {
        activity?.removeActivityResultListener(this)
        activity = null
        answerConsent(false)
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) =
        onAttachedToActivity(binding)

    override fun onDetachedFromActivityForConfigChanges() {
        activity?.removeActivityResultListener(this)
        activity = null
    }

    override fun prepare(): Boolean = EngineLibrary.prepare(context)

    override fun videoCodecs(callback: (Result<List<VideoCodecSupport>>) -> Unit) {
        thread(name = "fluxer-voice-codecs") {
            val codecs = runCatching(CodecCatalog::support)
            main.post { callback(codecs) }
        }
    }

    override fun attach(engine: Long) {
        detach()
        library = EngineLibrary.attach(engine, this)
        EngineLibrary.microphoneSessions.add(microphoneSession)
    }

    override fun detach() {
        captures.values.forEach { it.capture.stop() }
        captures.clear()
        views.values.forEach(VideoView::close)
        views.clear()
        EngineLibrary.microphoneSessions.remove(microphoneSession)
        library?.detach()
        library = null
    }

    override fun startAudio(
        speaker: Boolean,
        callback: (Result<Boolean>) -> Unit,
    ) = callback(Result.success(true))

    override fun stopAudio(callback: (Result<Unit>) -> Unit) = callback(Result.success(Unit))

    override fun createView(
        connection: Long,
        sessionId: String,
    ): Long {
        val view =
            VideoView(
                connection.toInt(),
                sessionId,
                textures.createSurfaceProducer(),
                attached(),
                displayGrid,
            ) { id, width, height ->
                main.post { events.onViewSize(id, width.toLong(), height.toLong()) {} }
            }
        views[view.id] = view
        return view.id
    }

    override fun disposeView(viewId: Long) {
        views.remove(viewId)?.close()
    }

    override fun startTrack(
        connection: Long,
        trackId: String,
        settings: CaptureSettings,
    ) {
        val library = attached()
        val id = connection.toInt()
        stopCapture(connection)
        val active = ActiveCapture(id)
        active.capture =
            TrackCapture.start(
                trackId = trackId,
                limits = settings.limits(),
                output = { library.pushVideo(active.connection, it) },
                codecFailed = { library.codecFailed(active.connection, it, encodes = true) },
                stalled =
                    if (settings.screen) {
                        null
                    } else {
                        { main.post { events.onCaptureStalled(active.connection.toLong()) {} } }
                    },
            ) ?: throw FlutterError("track", "No local track $trackId", null)
        captures[id] = active
    }

    override fun requestScreen(callback: (Result<Boolean>) -> Unit) {
        val host = activity?.activity
        if (host == null || consentCallback != null) {
            callback(Result.success(false))
            return
        }
        consentCallback = callback
        val manager = host.getSystemService(MediaProjectionManager::class.java)
        @Suppress("DEPRECATION")
        host.startActivityForResult(
            captureIntent(manager).addFlags(Intent.FLAG_ACTIVITY_NO_USER_ACTION),
            SCREEN_REQUEST,
        )
    }

    private fun captureIntent(manager: MediaProjectionManager): Intent =
        if (Build.VERSION.SDK_INT >= AUDIO_REQUEST_SDK) {
            try {
                manager.createScreenCaptureIntent(
                    MediaProjectionConfig.Builder().setAudioRequested(true).build(),
                )
            } catch (_: UnsupportedOperationException) {
                manager.createScreenCaptureIntent()
            }
        } else {
            manager.createScreenCaptureIntent()
        }

    override fun onActivityResult(
        requestCode: Int,
        resultCode: Int,
        data: Intent?,
    ): Boolean {
        if (requestCode != SCREEN_REQUEST) {
            return false
        }
        screenConsent = data.takeIf { resultCode == Activity.RESULT_OK }
        answerConsent(screenConsent != null)
        return true
    }

    override fun startScreen(
        connection: Long,
        settings: CaptureSettings,
    ) {
        val library = attached()
        val id = connection.toInt()
        stopCapture(connection)
        val consent = screenConsent ?: throw FlutterError("consent", "No screen consent", null)
        screenConsent = null
        val manager = context.getSystemService(MediaProjectionManager::class.java)
        val projection =
            manager.getMediaProjection(Activity.RESULT_OK, consent)
                ?: throw FlutterError("consent", "The screen consent was used", null)
        val active = ActiveCapture(id)
        active.capture =
            ScreenCapture(
                context = context,
                projection = projection,
                requested = settings.limits(),
                shareAudio = settings.shareAudio,
                video = { library.pushVideo(active.connection, it) },
                audio = { samples, frames ->
                    library.pushScreenAudio(
                        active.connection,
                        samples,
                        frames,
                        PlaybackAudio.CHANNELS,
                    )
                },
                codecFailed = { library.codecFailed(active.connection, it, encodes = true) },
                ended = { locked -> main.post { reportEnd(active, locked) } },
                visibilityChanged = { visible ->
                    main.post { events.onCaptureVisible(active.connection.toLong(), visible) {} }
                },
            )
        captures[id] = active
    }

    override fun updateCapture(
        connection: Long,
        settings: CaptureSettings,
    ) {
        captures[connection.toInt()]?.capture?.request(settings.limits())
    }

    override fun moveCapture(
        from: Long,
        to: Long,
    ) {
        val active = captures.remove(from.toInt()) ?: return
        active.connection = to.toInt()
        captures[active.connection] = active
        active.capture.requestKeyframe()
    }

    override fun stopCapture(connection: Long) {
        captures.remove(connection.toInt())?.capture?.stop()
    }

    override fun snapshotTrack(
        trackId: String,
        maxLongEdge: Long,
        callback: (Result<VideoSnapshot?>) -> Unit,
    ) {
        trackSnapshot?.cancel()
        trackSnapshot =
            TrackSnapshot.take(trackId, maxLongEdge.toInt()) { finished, snapshot ->
                main.post {
                    finished.close()
                    if (trackSnapshot === finished) {
                        trackSnapshot = null
                    }
                    callback(Result.success(snapshot))
                }
            }
        if (trackSnapshot == null) {
            callback(Result.success(null))
        }
    }

    override fun snapshotScreen(
        connection: Long,
        maxLongEdge: Long,
        callback: (Result<VideoSnapshot?>) -> Unit,
    ) {
        val screen = captures[connection.toInt()]?.capture as? ScreenCapture
        if (screen == null) {
            callback(Result.success(null))
            return
        }
        screen.takeSnapshot(maxLongEdge.toInt()) { main.post { callback(Result.success(it)) } }
    }

    override fun onFrame(
        connection: Int,
        sessionId: String,
        codec: Int,
        data: ByteArray,
        keyframe: Boolean,
    ) {
        val kind = VideoCodec.of(codec) ?: return
        views.values.forEach {
            if (it.connection == connection && it.sessionId == sessionId) {
                it.receive(kind, data, keyframe)
            }
        }
    }

    override fun onControl(
        connection: Int,
        layer: Int,
        codec: Int,
        encoder: Int,
        scalePermille: Int,
        bitrate: Int,
        maxFramerate: Int,
        maxLongEdge: Int,
        maxShortEdge: Int,
        maxPixels: Long,
        active: Boolean,
        keyframe: Boolean,
    ) {
        val kind = VideoCodec.of(codec) ?: return
        captures[connection]?.capture?.apply(
            LayerControl(
                layer = layer,
                codec = kind,
                encoder = EncoderPreference.of(encoder),
                scale = scalePermille / SCALE_FULL,
                limits = EncoderLimits(maxLongEdge, maxPixels, maxFramerate, bitrate),
                maxShortEdge = maxShortEdge,
                active = active,
                keyframe = keyframe,
            ),
        )
    }

    private fun attached(): EngineLibrary =
        library ?: throw FlutterError("engine", "The voice engine is not attached", null)

    private fun reportEnd(
        active: ActiveCapture,
        locked: Boolean,
    ) {
        if (!captures.remove(active.connection, active)) {
            return
        }
        val connection = active.connection.toLong()
        if (locked) {
            events.onCaptureLocked(connection) {}
        } else {
            events.onCaptureEnded(connection) {}
        }
    }

    private fun answerConsent(granted: Boolean) {
        consentCallback?.invoke(Result.success(granted))
        consentCallback = null
    }

    private fun CaptureSettings.limits() =
        EncoderLimits(
            maxLongEdge = maxLongEdge.toInt(),
            maxPixels = 0,
            maxFramerate = maxFramerate.toInt(),
            bitrate = bitrate.toInt(),
        )

    private companion object {
        const val SCREEN_REQUEST = 0x4656
        const val AUDIO_REQUEST_SDK = 37
        const val SCALE_FULL = 1_000.0
    }
}
