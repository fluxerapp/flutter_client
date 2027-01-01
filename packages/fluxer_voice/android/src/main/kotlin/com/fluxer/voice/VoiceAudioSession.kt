package com.fluxer.voice

import android.app.Activity
import android.app.UiModeManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.media.AudioAttributes
import android.media.AudioDeviceCallback
import android.media.AudioDeviceInfo
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.media.AudioRecordingConfiguration
import android.os.Build
import android.os.Handler
import android.os.HandlerThread
import android.os.Looper
import android.os.SystemClock
import android.telecom.Connection
import android.telephony.TelephonyManager
import androidx.annotation.RequiresApi
import com.hiennv.flutter_callkit_incoming.CallkitConnection
import java.util.concurrent.Executor

private const val REASSERT_DEBOUNCE_MS = 250L
private const val DEVICE_REFRESH_DEBOUNCE_MS = 300L
private const val OWN_CHANGE_GRACE_MS = 300L
private const val SETTLED_REAPPLY_MS = 2_000L
private const val FOCUS_RETRY_MS = 500L
private const val SCO_TIMEOUT_MS = 4_000L
private const val SCO_MAX_ATTEMPTS = 2
private const val REASSERT_MAX_COUNT = 6
private const val REASSERT_WINDOW_MS = 10_000L
private const val EVENT_LOG_CAPACITY = 40
private const val TELECOM_WATCH_MS = 1_000L
private const val AUTO_BLUETOOTH_MAX_COUNT = 3
private const val AUTO_BLUETOOTH_WINDOW_MS = 60_000L
private const val TELECOM_ROUTE_GRACE_MS = 3_000L
private const val SPEAKER_SETTLE_MS = 1_500L
private const val SPEAKER_STABLE_MS = 10_000L
private const val SPEAKER_MAX_RETRIES = 2
private const val SPEAKER_MAX_RETRIES_AFTER_FAILURE = 1
private const val EXTERNAL_CALL_POLL_MS = 1_000L
private const val EXTERNAL_CALL_SETTLE_MS = 500L
private const val EXTERNAL_CALL_AFTER_TELECOM_MS = 3_000L
private const val HANG_UP_CONFIRM_MS = 400L
private const val MUTE_SETTLE_MS = 600L
private const val MUTE_QUIET_MS = 1_500L
private const val UNMUTE_CALL_QUIET_MS = 3_000L
private const val LONG_AGO = Long.MIN_VALUE / 2

private val externalCallModes = setOf(
    AudioManager.MODE_IN_CALL,
    AudioManager.MODE_RINGTONE,
    AudioManager.MODE_CALL_SCREENING,
)

private val hangUpDeviceTypes = setOf(
    AudioDeviceInfo.TYPE_BLUETOOTH_SCO,
    AudioDeviceInfo.TYPE_BLE_HEADSET,
    AudioDeviceInfo.TYPE_WIRED_HEADSET,
    AudioDeviceInfo.TYPE_USB_HEADSET,
)

private val hangUpRoutes = setOf(VoiceOutputRoute.Bluetooth, VoiceOutputRoute.Headset)

internal class VoiceAudioSession(
    private val context: Context,
    val handler: Handler,
    private val emit: (NativeVoiceSessionState) -> Unit,
    private val clock: () -> Long = SystemClock::elapsedRealtime,
    private val connections: () -> List<CallkitConnection> = { telecomCallConnections(context) },
    private val registerPlatformListeners: Boolean = true,
    private val keepalive: VoiceKeepalive = SilentVoiceKeepalive(context),
    private val wifiLock: VoiceWifiLock = SystemVoiceWifiLock(context),
    private val telecomRequest: (CallkitConnection, VoiceOutputRoute, String?, Boolean) -> Unit =
        ::applyTelecomCallRoute,
    private val leaveTelecom: (CallkitConnection) -> Unit = ::leaveTelecomCall,
    private val reportHangUp: (String) -> Unit = TelecomCallReporter(context)::hungUp,
    private val reportHoldOver: (String) -> Unit = TelecomCallReporter(context)::holdOver,
) {
    private val audioManager = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
    private val executor = Executor { handler.post(it) }
    private val owners = linkedSetOf<String>()
    private val limiter = ReassertLimiter(REASSERT_MAX_COUNT, REASSERT_WINDOW_MS)
    private val autoBluetoothBudget = ReassertLimiter(AUTO_BLUETOOTH_MAX_COUNT, AUTO_BLUETOOTH_WINDOW_MS)
    private val eventLog = VoiceRouteEventLog(EVENT_LOG_CAPACITY, clock)
    private val proximity = ProximityScreenLock(context)
    private val telecomCalls = TelecomCallTracker()
    private val systemMute = SystemMuteFilter(clock)
    private val droppedHolds = linkedSetOf<String>()

    var activityProvider: () -> Activity? = { null }
    var hasListeners: Boolean = false
        set(value) {
            field = value
            syncDeviceCallback()
        }

    var desiredRoute: VoiceOutputRoute = VoiceOutputRoute.Speaker
        private set
    private var desiredDeviceId: Int? = null
    private var desiredExplicit = false
    private var builtInDefault: VoiceOutputRoute = VoiceOutputRoute.Speaker
    private var appliedRoute: VoiceOutputRoute? = null
    private var appliedDeviceId: Int? = null
    private var ownChangeUntil = 0L
    private var savedMicMute = false
    private var appliedMode: Int? = null
    private var focusRequest: AudioFocusRequest? = null
    private var focusState: String = "none"
    private var focusLost = false
    private var lastForcedApplyAt = Long.MIN_VALUE / 2
    private var telecomOwnsRoute = false
    private var waitingForExternalCall = false
    private var deviceCallbackRegistered = false
    private var receiversRegistered = false
    private var deviceSnapshot: Set<Int> = emptySet()
    private var pendingReassert: Runnable? = null
    private var deferredReassert: Runnable? = null
    private var pendingDeviceRefresh: Runnable? = null
    private var settledReapply: Runnable? = null
    private var telecomWatch: Runnable? = null
    private var scoTimeout: Runnable? = null
    private var scoRequested = false
    private var scoConnected = false
    private var scoAttempts = 0
    private var bluetoothFailed = false
    private var micSilenced = false
    private var muteCheck: Runnable? = null
    private var microphoneSession: Int? = null
    private var externalCall = false
    private var externalCallPoll: Runnable? = null
    private var externalCallCheck: Runnable? = null
    private var hangUpCheck: Runnable? = null
    private var externalCallSeenAt = LONG_AGO
    private var telecomEndedAt = LONG_AGO
    private var telecomChangedAt = LONG_AGO
    private var recordingInputType: Int? = null
    private var autoBluetoothGaveUp = false
    private var telecomRoute: VoiceOutputRoute? = null
    private var telecomBluetoothRequestedAt = Long.MIN_VALUE / 2
    private var speakerAskedAt = LONG_AGO
    private var speakerRetries = 0
    private var telecomSpeakerFailed = false
    private var api31: Api31Listeners? = null
    private var recordingListener: RecordingListener? = null

    val isActive: Boolean
        get() = owners.isNotEmpty()

    private val focusListener = AudioManager.OnAudioFocusChangeListener { change ->
        if (Looper.myLooper() == handler.looper) {
            onFocusChange(change)
        } else {
            handler.post { onFocusChange(change) }
        }
    }

    private val deviceCallback = object : AudioDeviceCallback() {
        override fun onAudioDevicesAdded(addedDevices: Array<out AudioDeviceInfo>) {
            scheduleDeviceRefresh("added=${addedDevices.joinToString { it.type.toString() }}")
        }

        override fun onAudioDevicesRemoved(removedDevices: Array<out AudioDeviceInfo>) {
            scheduleDeviceRefresh("removed=${removedDevices.joinToString { it.type.toString() }}")
        }
    }

    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            when (intent.action) {
                AudioManager.ACTION_AUDIO_BECOMING_NOISY -> scheduleDeviceRefresh("becomingNoisy", force = true)
                AudioManager.ACTION_SCO_AUDIO_STATE_UPDATED -> onScoState(
                    intent.getIntExtra(AudioManager.EXTRA_SCO_AUDIO_STATE, AudioManager.SCO_AUDIO_STATE_ERROR),
                )
                AudioManager.ACTION_MICROPHONE_MUTE_CHANGED -> scheduleMuteCheck()
            }
        }
    }

    fun acquire(owner: String) {
        val wasActive = isActive
        owners.add(owner)
        if (wasActive) {
            log("acquire owner=$owner owners=$owners")
            return
        }
        val mode = audioManager.mode
        log("activate owner=$owner mode=$mode")
        appliedMode = mode
        savedMicMute = audioManager.isMicrophoneMute
        telecomChangedAt = clock()
        FluxerRouteOwnership.holdsRoute = true
        limiter.reset()
        resetAutoBluetooth()
        bluetoothFailed = false
        requestFocus(retry = true)
        registerSessionListeners()
        deviceSnapshot = currentDeviceIds()
        setVolumeKeys(true)
        audioManager.isMicrophoneMute = false
        applyRoute("activate", force = true)
        startKeepalive()
        wifiLock.acquire()
        scheduleSettledReapply()
    }

    fun release(owner: String) {
        if (!owners.remove(owner)) {
            return
        }
        if (isActive) {
            log("release owner=$owner owners=$owners")
            return
        }
        deactivate(owner)
    }

    fun setPreferredRoute(route: VoiceOutputRoute, deviceId: Int?, explicit: Boolean) {
        val changed = route != desiredRoute || deviceId != desiredDeviceId || explicit != desiredExplicit
        desiredRoute = route
        desiredDeviceId = deviceId
        desiredExplicit = explicit
        if (route == VoiceOutputRoute.Speaker || route == VoiceOutputRoute.Earpiece) {
            builtInDefault = route
        }
        log("preferred route=${route.name} deviceId=$deviceId explicit=$explicit changed=$changed")
        if (!isActive) {
            return
        }
        if (changed) {
            limiter.reset()
            resetAutoBluetooth()
            speakerRetries = 0
        }
        applyRoute("preferred", telecomForce = changed)
    }

    fun refreshRoute(reason: String) {
        if (!isActive) {
            return
        }
        applyRoute(reason, force = true)
    }

    fun onTelecomActivated() {
        telecomChangedAt = clock()
        speakerAskedAt = clock()
        refreshRoute("telecomActive")
    }

    fun setMicrophoneSession(session: Int?) {
        if (session == microphoneSession) {
            return
        }
        microphoneSession = session
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            recordingListener?.refresh()
        }
    }

    fun clearMicrophoneMute() {
        if (!isActive) {
            return
        }
        val systemMuted = audioManager.isMicrophoneMute
        val wasReported = systemMute.isMuted
        if (!systemMuted && !wasReported) {
            return
        }
        cancel(muteCheck)
        muteCheck = null
        log("clearMicrophoneMute")
        systemMute.onCleared()
        if (systemMuted) {
            audioManager.isMicrophoneMute = false
        }
        if (wasReported) {
            emitState("microphoneMuted")
        }
    }

    fun currentState(): NativeVoiceSessionState {
        if (isActive) {
            refreshExternalCall(telecomConnections())
            checkMicrophoneMute()
        }
        return state("state")
    }

    fun availableRouteNames(): List<String> {
        return availableVoiceOutputRouteNames(outputTypes(audioManager), hasEarpiece())
    }

    fun availableRoutes(): List<NativeVoiceRoute> {
        return availableRouteNames().map { voiceOutputRouteFromName(it).toMessage() }
    }

    fun outputDeviceMessages(): List<NativeVoiceDevice> {
        return voiceOutputDevices(
            outputDevices(audioManager),
            hasEarpiece(),
            appliedDeviceId ?: activeCommunicationDeviceId(audioManager),
        ).map { it.toMessage() }
    }

    fun diagnostics(): String {
        val devices = outputDevices(audioManager).joinToString(prefix = "[", postfix = "]") {
            "${it.type}:${it.id}"
        }
        return voiceRouteDiagnostics(audioManager, connections(), telecomOwnsRoute) +
            " owners=$owners" +
            " desired=${desiredRoute.name}/${desiredDeviceId}/explicit=$desiredExplicit" +
            " builtInDefault=${builtInDefault.name}" +
            " applied=${appliedRoute?.name}/${appliedDeviceId}" +
            " appliedMode=$appliedMode" +
            " focus=$focusState" +
            " focusLost=$focusLost" +
            " waitingForExternalCall=$waitingForExternalCall" +
            " keepalive=${keepalive.isPlaying}" +
            " wifiLock=${wifiLock.isHeld}" +
            " externalCall=$externalCall" +
            " microphoneMuted=${systemMute.isMuted}" +
            " micSilenced=$micSilenced" +
            " recordingInput=${recordingInputType ?: "none"}" +
            " inputMismatch=${inputMismatch()}" +
            " autoBluetooth=wanted:${automaticBluetoothWanted()}/gaveUp:$autoBluetoothGaveUp" +
            " speakerRetries=$speakerRetries/failed:$telecomSpeakerFailed" +
            " sco=requested:$scoRequested/connected:$scoConnected/failed:$bluetoothFailed" +
            " devices=$devices" +
            " proximity=${proximity.isHeld}" +
            " events=${eventLog.snapshot()}"
    }

    fun state(type: String): NativeVoiceSessionState = NativeVoiceSessionState(
        type = type,
        active = isActive,
        route = (currentRoute() ?: desiredRoute).toMessage(),
        routes = availableRoutes(),
        devices = outputDeviceMessages(),
        activeDeviceId = (appliedDeviceId ?: activeCommunicationDeviceId(audioManager))?.toLong(),
        telecom = telecomOwnsRoute,
        micSilenced = micSilenced,
        inputMismatch = inputMismatch(),
        microphoneMuted = systemMute.isMuted,
        externalCall = externalCall,
    )

    fun onActivityVisibilityChanged() {
        if (isActive) {
            setVolumeKeys(true)
        }
        updateProximity()
    }

    internal fun onFocusChange(change: Int) {
        focusState = when (change) {
            AudioManager.AUDIOFOCUS_GAIN -> "gain"
            AudioManager.AUDIOFOCUS_LOSS -> "loss"
            AudioManager.AUDIOFOCUS_LOSS_TRANSIENT -> "lossTransient"
            AudioManager.AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK -> "duck"
            else -> "change$change"
        }
        log("focus=$focusState")
        when (change) {
            AudioManager.AUDIOFOCUS_LOSS,
            AudioManager.AUDIOFOCUS_LOSS_TRANSIENT,
            -> {
                focusLost = true
                if (needsModePolling()) {
                    pollExternalCall()
                }
            }
            AudioManager.AUDIOFOCUS_GAIN -> {
                val wasLost = focusLost
                focusLost = false
                if (wasLost && isActive && !telecomOwnsRoute) {
                    limiter.reset()
                    applyRoute("focusGain", force = true)
                }
            }
        }
    }

    internal fun onModeChanged(mode: Int) {
        appliedMode = mode
        if (!isActive) {
            return
        }
        log("modeChanged=$mode")
        refreshExternalCall(telecomConnections())
        when {
            mode == AudioManager.MODE_IN_COMMUNICATION -> {
                if (reclaimIfTelecomEnded()) {
                    return
                }
                if (waitingForExternalCall) {
                    waitingForExternalCall = false
                    limiter.reset()
                    applyRoute("externalCallEnded", force = true)
                    return
                }
                if (!telecomOwnsRoute && desiredExplicit && communicationDeviceDrifted()) {
                    scheduleReassert("modeConfirmed", force = true)
                }
            }
            mode in externalCallModes -> {
                waitingForExternalCall = true
                cancelReasserts()
            }
            telecomOwnsRoute -> reclaimIfTelecomEnded()
            waitingForExternalCall -> {
                waitingForExternalCall = false
                limiter.reset()
                applyRoute("externalCallEnded", force = true)
            }
            else -> scheduleReassert("mode", force = true)
        }
    }

    internal fun onCommunicationDeviceChanged(device: AudioDeviceInfo?) {
        if (!isActive) {
            return
        }
        if (reclaimIfTelecomEnded()) {
            return
        }
        if (telecomOwnsRoute) {
            val calls = telecomConnections()
            appliedRoute = telecomActualRoute(calls) ?: appliedRoute
            pushTelecomBackToBluetooth(calls, "commDevice")
            updateProximity()
            emitState("routeChanged")
            return
        }
        if (waitingForExternalCall || device?.id == appliedDeviceId) {
            return
        }
        if (device == null && clock() < ownChangeUntil) {
            return
        }
        if (desiredExplicit && appliedRoute == desiredRoute) {
            log("commDeviceChanged=${device?.type}:${device?.id} expected=$appliedDeviceId reassert")
            scheduleReassert("commDevice", force = false)
            return
        }
        if (movedOffAutomaticBluetooth(device) && tryAutoBluetooth("commDevice=${device?.type}")) {
            scheduleAutoBluetoothPushBack()
            return
        }
        appliedDeviceId = device?.id
        appliedRoute = device?.let { voiceOutputDeviceKind(it.type)?.route } ?: appliedRoute
        log("commDeviceChanged=${device?.type}:${device?.id} adopted")
        updateProximity()
        emitState("routeChanged")
    }

    internal fun onScoState(state: Int) {
        log("scoState=$state")
        if (!scoRequested) {
            return
        }
        when (state) {
            AudioManager.SCO_AUDIO_STATE_CONNECTED -> {
                scoConnected = true
                cancel(scoTimeout)
                scoTimeout = null
            }
            AudioManager.SCO_AUDIO_STATE_DISCONNECTED -> {
                if (scoConnected) {
                    releaseLegacySco()
                    scheduleDeviceRefresh("scoLost", force = true)
                }
            }
        }
    }

    internal fun onRecordingChanged(silenced: Boolean, inputType: Int?) {
        val silencedChanged = silenced != micSilenced
        val inputChanged = inputType != recordingInputType
        if (!silencedChanged && !inputChanged) {
            return
        }
        micSilenced = silenced
        recordingInputType = inputType
        if (silencedChanged) {
            log("micSilenced=$silenced")
            emitState("micSilenced")
            return
        }
        log("recordingInput=${inputType ?: "none"} mismatch=${inputMismatch()}")
        emitState("recordingChanged")
    }

    private fun deactivate(owner: String) {
        log("deactivate owner=$owner")
        cancelReasserts()
        cancel(pendingDeviceRefresh)
        pendingDeviceRefresh = null
        cancel(settledReapply)
        settledReapply = null
        cancel(telecomWatch)
        telecomWatch = null
        cancel(externalCallPoll)
        externalCallPoll = null
        cancel(externalCallCheck)
        externalCallCheck = null
        cancel(hangUpCheck)
        hangUpCheck = null
        cancel(muteCheck)
        muteCheck = null
        telecomCalls.reset()
        droppedHolds.clear()
        releaseLegacySco()
        unregisterSessionListeners()
        keepalive.stop()
        wifiLock.release()
        if (!telecomOwnsRoute) {
            releaseVoiceOutputRoute(audioManager)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S || audioManager.mode !in externalCallModes) {
            audioManager.mode = AudioManager.MODE_NORMAL
        }
        telecomOwnsRoute = false
        waitingForExternalCall = false
        abandonFocus()
        audioManager.isMicrophoneMute = savedMicMute
        setVolumeKeys(false)
        appliedRoute = null
        appliedDeviceId = null
        focusLost = false
        micSilenced = false
        systemMute.reset()
        externalCall = false
        recordingInputType = null
        telecomRoute = null
        FluxerRouteOwnership.holdsRoute = false
        proximity.update(false)
        emitState("routeChanged")
    }

    private fun applyRoute(reason: String, force: Boolean = false, telecomForce: Boolean = false) {
        if (!isActive) {
            return
        }
        try {
            applyRouteUnguarded(reason, force, telecomForce)
        } catch (error: SecurityException) {
            log("apply reason=$reason denied: ${error.message}")
        }
    }

    private fun applyRouteUnguarded(reason: String, force: Boolean, telecomForce: Boolean) {
        val calls = telecomConnections()
        if (calls.isNotEmpty()) {
            applyTelecomRoute(calls, reason, telecomForce)
            return
        }
        var forceApply = force
        if (telecomOwnsRoute) {
            telecomOwnsRoute = false
            cancel(telecomWatch)
            telecomWatch = null
            forceApply = true
            log("telecom ended, reclaiming route")
            requestFocus(retry = false)
        }
        val deferred = externalCallActive()
        refreshExternalCall(calls)
        if (deferred) {
            log("defer $reason: external call")
            return
        }
        audioManager.mode = AudioManager.MODE_IN_COMMUNICATION
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
            appliedMode = audioManager.mode
        }
        ownChangeUntil = clock() + OWN_CHANGE_GRACE_MS
        if (forceApply) {
            lastForcedApplyAt = clock()
        }
        val devices = outputDevices(audioManager)
        val names = if (desiredDeviceId != null && devices.any { it.id == desiredDeviceId }) {
            availableVoiceOutputRouteNames(devices.map { it.type }.toSet(), hasEarpiece())
        } else {
            automaticRouteNames(devices, hasEarpiece())
        }
        val unavailable = if (bluetoothFailed) setOf(VoiceOutputRoute.Bluetooth) else emptySet()
        val order = voiceRouteSearchOrder(desiredRoute, builtInDefault, names, unavailable)
        var chosen: VoiceOutputRoute? = null
        var chosenDeviceId: Int? = null
        for (route in order) {
            val requestedId = if (route == desiredRoute) desiredDeviceId else null
            val deviceId = applyVoiceOutputRoute(audioManager, route, requestedId, forceApply)
            if (deviceId != null || Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
                chosen = route
                chosenDeviceId = deviceId
                break
            }
        }
        appliedRoute = chosen
        appliedDeviceId = chosenDeviceId
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
            if (chosen == VoiceOutputRoute.Bluetooth) startLegacySco() else releaseLegacySco()
        }
        log("apply reason=$reason force=$forceApply route=${chosen?.name} deviceId=$chosenDeviceId")
        updateProximity()
        emitState("routeChanged")
    }

    private fun applyTelecomRoute(
        calls: List<CallkitConnection>,
        reason: String,
        force: Boolean,
    ) {
        val handingOff = !telecomOwnsRoute
        if (handingOff) {
            telecomOwnsRoute = true
            telecomChangedAt = clock()
            speakerRetries = 0
            cancelReasserts()
            releaseLegacySco()
            safeClearCommunicationDevice(audioManager)
            abandonFocus()
            log("handoff to telecom calls=${calls.size}")
            scheduleTelecomWatch()
        }
        val actual = telecomActualRoute(calls)
        when {
            desiredExplicit ->
                requestTelecomRoute(calls, desiredRoute, desiredDeviceId, force = force || handingOff)
            handingOff && automaticBluetoothWanted() && actual != VoiceOutputRoute.Bluetooth -> {
                log("autoBluetooth telecom handoff")
                requestTelecomRoute(calls, VoiceOutputRoute.Bluetooth, automaticBluetoothDeviceId(), force = false)
            }
            else -> pushTelecomBackToBluetooth(calls, reason)
        }
        telecomRoute = actual
        appliedDeviceId = null
        appliedRoute = telecomRoute ?: desiredRoute
        log("telecom apply reason=$reason explicit=$desiredExplicit route=${appliedRoute?.name}")
        refreshExternalCall(calls)
        updateProximity()
        emitState("routeChanged")
    }

    private fun reclaimIfTelecomEnded(): Boolean {
        if (!telecomOwnsRoute || telecomConnections().isNotEmpty()) {
            return false
        }
        limiter.reset()
        applyRoute("telecomEnded", force = true)
        return true
    }

    private fun scheduleTelecomWatch() {
        cancel(telecomWatch)
        val work = object : Runnable {
            override fun run() {
                if (!isActive || !telecomOwnsRoute) {
                    telecomWatch = null
                    return
                }
                if (reclaimIfTelecomEnded()) {
                    return
                }
                checkTelecomRoute()
                if (recoverStuckSpeaker()) {
                    return
                }
                handler.postDelayed(this, TELECOM_WATCH_MS)
            }
        }
        telecomWatch = work
        handler.postDelayed(work, TELECOM_WATCH_MS)
    }

    private fun checkTelecomRoute() {
        val calls = telecomConnections()
        refreshExternalCall(calls)
        checkMicrophoneMute()
        val actual = telecomActualRoute(calls)
        pushTelecomBackToBluetooth(calls, "watch")
        if (actual != telecomRoute) {
            log("telecom route=${actual?.name}")
            telecomChangedAt = clock()
            telecomRoute = actual
            appliedRoute = actual ?: appliedRoute
            updateProximity()
            emitState("routeChanged")
        }
    }

    private fun recoverStuckSpeaker(): Boolean {
        val calls = telecomConnections()
        val sinceAsked = clock() - speakerAskedAt
        if (!isSpeakerStuck(calls)) {
            if (sinceAsked >= SPEAKER_STABLE_MS) {
                speakerRetries = 0
            }
            return false
        }
        if (sinceAsked < SPEAKER_SETTLE_MS) {
            return false
        }
        val maxRetries = if (telecomSpeakerFailed) SPEAKER_MAX_RETRIES_AFTER_FAILURE else SPEAKER_MAX_RETRIES
        if (speakerRetries < maxRetries) {
            speakerRetries++
            log("telecom speaker stuck retry=$speakerRetries")
            requestTelecomRoute(calls, VoiceOutputRoute.Earpiece, null, force = true)
            requestTelecomRoute(calls, VoiceOutputRoute.Speaker, null, force = true)
            return false
        }
        telecomSpeakerFailed = true
        log("telecom speaker stuck, leaving telecom")
        calls.forEach(leaveTelecom)
        return reclaimIfTelecomEnded()
    }

    private fun isSpeakerStuck(calls: List<CallkitConnection>): Boolean {
        return desiredExplicit &&
            desiredRoute == VoiceOutputRoute.Speaker &&
            calls.isNotEmpty() &&
            calls.all { it.state == Connection.STATE_ACTIVE } &&
            !externalCall &&
            !isNearOtherCall() &&
            isSpeakerStuckOnEarpiece(telecomActualRoute(calls), communicationDeviceRoute(audioManager))
    }

    private fun pushTelecomBackToBluetooth(calls: List<CallkitConnection>, reason: String) {
        val actual = telecomActualRoute(calls) ?: return
        if (actual == VoiceOutputRoute.Bluetooth || !automaticBluetoothWanted()) {
            return
        }
        if (clock() - telecomBluetoothRequestedAt < TELECOM_ROUTE_GRACE_MS) {
            return
        }
        if (!tryAutoBluetooth("telecom:$reason route=${actual.name}")) {
            return
        }
        requestTelecomRoute(calls, VoiceOutputRoute.Bluetooth, automaticBluetoothDeviceId(), force = true)
    }

    private fun requestTelecomRoute(
        calls: List<CallkitConnection>,
        route: VoiceOutputRoute,
        deviceId: Int?,
        force: Boolean,
    ) {
        val bluetoothAddress = if (hasBluetoothConnectPermission(context)) {
            requestedBluetoothAddress(audioManager, route, deviceId)
        } else {
            null
        }
        telecomChangedAt = clock()
        if (route == VoiceOutputRoute.Bluetooth) {
            telecomBluetoothRequestedAt = clock()
        }
        if (route == VoiceOutputRoute.Speaker && force) {
            speakerAskedAt = clock()
        }
        for (connection in calls) {
            telecomRequest(connection, route, bluetoothAddress, force)
        }
    }

    private fun automaticBluetoothWanted(): Boolean {
        return !desiredExplicit &&
            desiredRoute == VoiceOutputRoute.Bluetooth &&
            !bluetoothFailed &&
            !autoBluetoothGaveUp &&
            automaticBluetoothDeviceId() != null
    }

    private fun automaticBluetoothDeviceId(): Int? {
        return autoSelectableDevices(outputDevices(audioManager))
            .firstOrNull { it.type in bluetoothCommunicationDeviceTypes }
            ?.id
    }

    private fun movedOffAutomaticBluetooth(device: AudioDeviceInfo?): Boolean {
        if (appliedRoute != VoiceOutputRoute.Bluetooth || !automaticBluetoothWanted()) {
            return false
        }
        return device == null || voiceOutputDeviceKind(device.type)?.route != VoiceOutputRoute.Bluetooth
    }

    private fun tryAutoBluetooth(reason: String): Boolean {
        if (autoBluetoothBudget.tryAcquire(clock())) {
            log("autoBluetooth pushBack $reason")
            return true
        }
        autoBluetoothGaveUp = true
        log("autoBluetooth gave up $reason")
        return false
    }

    private fun scheduleAutoBluetoothPushBack() {
        cancelReasserts()
        val work = Runnable {
            pendingReassert = null
            applyRoute("autoBluetooth", force = true)
        }
        pendingReassert = work
        handler.postDelayed(work, REASSERT_DEBOUNCE_MS)
    }

    private fun resetAutoBluetooth() {
        autoBluetoothBudget.reset()
        autoBluetoothGaveUp = false
    }

    private fun inputMismatch(): Boolean {
        val input = recordingInputType ?: return false
        if (input in bluetoothInputDeviceTypes || currentRoute() != VoiceOutputRoute.Bluetooth) {
            return false
        }
        return autoSelectableDevices(outputDevices(audioManager)).any { it.type in bluetoothInputDeviceTypes }
    }

    private fun telecomActualRoute(calls: List<CallkitConnection>): VoiceOutputRoute? {
        return calls.firstNotNullOfOrNull { connection ->
            @Suppress("DEPRECATION")
            connection.callAudioState?.route?.let(::voiceOutputRouteForTelecom)
        }
    }

    private fun currentRoute(): VoiceOutputRoute? {
        if (telecomOwnsRoute) {
            return telecomActualRoute(connections()) ?: appliedRoute
        }
        return appliedRoute
    }

    private fun telecomConnections(): List<CallkitConnection> {
        val calls = connections()
        val now = clock()
        if (isOtherCallAudible()) {
            externalCallSeenAt = now
        }
        telecomCalls.update(calls, now).forEach(::onTelecomCallEnded)
        return calls
    }

    private fun isOtherCallAudible(): Boolean {
        return audioManager.mode in externalCallModes || audioManager.activePlaybackConfigurations.any {
            it.audioAttributes.usage == AudioAttributes.USAGE_NOTIFICATION_RINGTONE
        }
    }

    private fun hangUpSurroundings(playedOnHeadset: Boolean): HangUpSurroundings {
        val now = clock()
        return HangUpSurroundings(
            externalCall = isOtherCallAudible(),
            sinceExternalCallMs = now - externalCallSeenAt,
            sinceRouteChangeMs = now - telecomChangedAt,
            hasHangUpDevice = playedOnHeadset && isHangUpDeviceConnected() || isInCar(),
        )
    }

    private fun isInCar(): Boolean {
        val uiMode = context.getSystemService(Context.UI_MODE_SERVICE) as? UiModeManager
        return uiMode?.currentModeType == Configuration.UI_MODE_TYPE_CAR
    }

    private fun isHangUpDeviceConnected(): Boolean {
        return audioManager.getDevices(AudioManager.GET_DEVICES_OUTPUTS).any { it.type in hangUpDeviceTypes } ||
            outputDevices(audioManager).any { it.type in hangUpDeviceTypes }
    }

    private fun onTelecomCallEnded(ended: EndedTelecomCall) {
        val playedOnHeadset = telecomRoute in hangUpRoutes
        val around = hangUpSurroundings(playedOnHeadset)
        val verdict = hangUpVerdict(ended, around)
        telecomEndedAt = clock()
        log(
            "telecom call ended verdict=${verdict.name} cause=${ended.cause} active=${ended.activeForMs}ms " +
                "holding=${ended.wasHolding} sinceHeld=${ended.sinceHeldMs}ms " +
                "sinceRouteChange=${around.sinceRouteChangeMs}ms device=${around.hasHangUpDevice}",
        )
        if (ended.wasHolding) {
            droppedHolds.add(ended.callId)
            pollExternalCall()
        }
        if (verdict != HangUpVerdict.UserHungUp) {
            return
        }
        cancel(hangUpCheck)
        val work = Runnable {
            hangUpCheck = null
            val confirmed = hangUpVerdict(
                ended,
                hangUpSurroundings(playedOnHeadset).copy(sinceRouteChangeMs = around.sinceRouteChangeMs),
            )
            log("telecom hang up confirmed=${confirmed.name}")
            if (confirmed == HangUpVerdict.UserHungUp) {
                reportHangUp(ended.callId)
            }
        }
        hangUpCheck = work
        handler.postDelayed(work, HANG_UP_CONFIRM_MS)
    }

    private fun checkMicrophoneMute() {
        if (muteCheck == null && audioManager.isMicrophoneMute != systemMute.isMuted) {
            scheduleMuteCheck()
        }
    }

    private fun scheduleMuteCheck() {
        if (!isActive) {
            return
        }
        cancel(muteCheck)
        val work = Runnable {
            muteCheck = null
            val systemMuted = audioManager.isMicrophoneMute
            if (clock() - telecomChangedAt < MUTE_QUIET_MS || !systemMuted && isNearOtherCall()) {
                scheduleMuteCheck()
            } else {
                settleMicrophoneMute(systemMuted)
            }
        }
        muteCheck = work
        handler.postDelayed(work, maxOf(MUTE_SETTLE_MS, telecomChangedAt + MUTE_QUIET_MS - clock()))
    }

    private fun isNearOtherCall(): Boolean {
        val now = clock()
        if (isOtherCallAudible()) {
            externalCallSeenAt = now
        }
        return now - externalCallSeenAt < UNMUTE_CALL_QUIET_MS
    }

    private fun settleMicrophoneMute(systemMuted: Boolean) {
        when (systemMute.onSettled(systemMuted)) {
            SystemMuteAction.None -> Unit
            SystemMuteAction.Report -> {
                log("microphoneMuted=$systemMuted")
                emitState("microphoneMuted")
            }
            SystemMuteAction.ClearAgain -> {
                log("microphoneMuted came back, clearing again")
                audioManager.isMicrophoneMute = false
            }
        }
    }

    private fun isPhoneCallActive(calls: List<CallkitConnection>): Boolean {
        return audioManager.mode == AudioManager.MODE_IN_CALL &&
            (calls.isEmpty() || calls.any { it.state == Connection.STATE_HOLDING }) &&
            !isTelephonyIdle()
    }

    @Suppress("DEPRECATION")
    private fun isTelephonyIdle(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            return false
        }
        val telephony = context.getSystemService(Context.TELEPHONY_SERVICE) as? TelephonyManager ?: return false
        return try {
            telephony.callState == TelephonyManager.CALL_STATE_IDLE
        } catch (_: SecurityException) {
            false
        }
    }

    private fun refreshExternalCall(calls: List<CallkitConnection>) {
        if (!isPhoneCallActive(calls)) {
            cancel(externalCallCheck)
            externalCallCheck = null
            setExternalCall(false)
            return
        }
        if (externalCall || externalCallCheck != null) {
            return
        }
        val work = Runnable {
            externalCallCheck = null
            if (isPhoneCallActive(connections())) {
                setExternalCall(true)
                pollExternalCall()
            }
        }
        externalCallCheck = work
        val justEnded = clock() - telecomEndedAt < EXTERNAL_CALL_AFTER_TELECOM_MS
        handler.postDelayed(work, if (justEnded) EXTERNAL_CALL_AFTER_TELECOM_MS else EXTERNAL_CALL_SETTLE_MS)
    }

    private fun setExternalCall(active: Boolean) {
        if (active == externalCall) {
            return
        }
        externalCall = active
        log("externalCall=$active")
        emitState("externalCall")
    }

    private fun pollExternalCall() {
        if (!isActive || externalCallPoll != null) {
            return
        }
        val work = object : Runnable {
            override fun run() {
                refreshExternalCall(telecomConnections())
                endDroppedHolds()
                if (externalCall || droppedHolds.isNotEmpty() || needsModePolling()) {
                    handler.postDelayed(this, EXTERNAL_CALL_POLL_MS)
                } else {
                    externalCallPoll = null
                }
            }
        }
        externalCallPoll = work
        handler.postDelayed(work, EXTERNAL_CALL_POLL_MS)
    }

    private fun needsModePolling(): Boolean = focusLost && Build.VERSION.SDK_INT < Build.VERSION_CODES.S

    private fun endDroppedHolds() {
        if (droppedHolds.isEmpty() || audioManager.mode in externalCallModes) {
            return
        }
        log("dropped hold over")
        val over = droppedHolds.toList()
        droppedHolds.clear()
        over.forEach(reportHoldOver)
    }

    private fun externalCallActive(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
            waitingForExternalCall = audioManager.mode in externalCallModes
        } else {
            waitingForExternalCall = appliedMode in externalCallModes
        }
        return waitingForExternalCall
    }

    private fun communicationDeviceDrifted(): Boolean {
        val expected = appliedDeviceId ?: return false
        return safeCommunicationDeviceId(audioManager) != expected
    }

    private fun scheduleReassert(reason: String, force: Boolean) {
        cancel(pendingReassert)
        val work = Runnable {
            pendingReassert = null
            val now = clock()
            if (limiter.tryAcquire(now)) {
                applyRoute("reassert:$reason", force = force)
                return@Runnable
            }
            if (deferredReassert != null) {
                return@Runnable
            }
            val delay = limiter.millisUntilNextSlot(now)
            log("reassert capped reason=$reason retryIn=${delay}ms")
            val deferred = Runnable {
                deferredReassert = null
                applyRoute("reassertDeferred:$reason", force = force)
            }
            deferredReassert = deferred
            handler.postDelayed(deferred, delay)
        }
        pendingReassert = work
        handler.postDelayed(work, REASSERT_DEBOUNCE_MS)
    }

    private fun cancelReasserts() {
        cancel(pendingReassert)
        pendingReassert = null
        cancel(deferredReassert)
        deferredReassert = null
    }

    private fun scheduleSettledReapply() {
        cancel(settledReapply)
        val work = Runnable {
            settledReapply = null
            if (isActive && !telecomOwnsRoute && clock() - lastForcedApplyAt >= SETTLED_REAPPLY_MS / 2) {
                applyRoute("settled", force = true)
            }
        }
        settledReapply = work
        handler.postDelayed(work, SETTLED_REAPPLY_MS)
    }

    private fun scheduleDeviceRefresh(reason: String, force: Boolean = false) {
        cancel(pendingDeviceRefresh)
        val work = Runnable {
            pendingDeviceRefresh = null
            val ids = currentDeviceIds()
            if (!force && ids == deviceSnapshot) {
                log("devices unchanged $reason")
                return@Runnable
            }
            val added = ids - deviceSnapshot
            deviceSnapshot = ids
            telecomChangedAt = clock()
            if (added.isNotEmpty()) {
                bluetoothFailed = false
            }
            resetAutoBluetooth()
            log("devices $reason")
            if (isActive) {
                applyRoute("devices")
            }
            emitState("devicesChanged")
        }
        pendingDeviceRefresh = work
        handler.postDelayed(work, DEVICE_REFRESH_DEBOUNCE_MS)
    }

    private fun currentDeviceIds(): Set<Int> {
        return outputDevices(audioManager).map { it.id }.toSet()
    }

    private fun requestFocus(retry: Boolean) {
        val result = try {
            val request = focusRequest ?: AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                .setAudioAttributes(
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_VOICE_COMMUNICATION)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                        .build(),
                )
                .setAcceptsDelayedFocusGain(true)
                .setOnAudioFocusChangeListener(focusListener, handler)
                .build()
                .also { focusRequest = it }
            audioManager.requestAudioFocus(request)
        } catch (_: SecurityException) {
            AudioManager.AUDIOFOCUS_REQUEST_FAILED
        }
        focusState = when (result) {
            AudioManager.AUDIOFOCUS_REQUEST_GRANTED -> "gain"
            AudioManager.AUDIOFOCUS_REQUEST_DELAYED -> "delayed"
            else -> "failed"
        }
        if (result == AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
            focusLost = false
        }
        log("requestFocus=$focusState")
        if (result == AudioManager.AUDIOFOCUS_REQUEST_FAILED && retry) {
            handler.postDelayed({ if (isActive && !telecomOwnsRoute) requestFocus(retry = false) }, FOCUS_RETRY_MS)
        }
    }

    private fun abandonFocus() {
        try {
            focusRequest?.let { audioManager.abandonAudioFocusRequest(it) }
        } catch (_: RuntimeException) {
        }
        focusState = "none"
    }

    private fun startKeepalive() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            return
        }
        keepalive.start()
        log("keepalive=${keepalive.isPlaying}")
    }

    private fun registerSessionListeners() {
        if (registerPlatformListeners && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && api31 == null) {
            api31 = Api31Listeners(
                audioManager,
                executor,
                ::onModeChanged,
                ::onCommunicationDeviceChanged,
            ).also { it.register() }
        }
        if (registerPlatformListeners && Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && recordingListener == null) {
            recordingListener = RecordingListener(
                audioManager,
                handler,
                { microphoneSession },
                ::onRecordingChanged,
            ).also { it.register() }
        }
        if (!receiversRegistered) {
            val filter = IntentFilter().apply {
                addAction(AudioManager.ACTION_AUDIO_BECOMING_NOISY)
                addAction(AudioManager.ACTION_SCO_AUDIO_STATE_UPDATED)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                    addAction(AudioManager.ACTION_MICROPHONE_MUTE_CHANGED)
                }
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                context.registerReceiver(receiver, filter, null, handler, Context.RECEIVER_NOT_EXPORTED)
            } else {
                context.registerReceiver(receiver, filter, null, handler)
            }
            receiversRegistered = true
        }
        syncDeviceCallback()
    }

    private fun unregisterSessionListeners() {
        api31?.unregister()
        api31 = null
        recordingListener?.unregister()
        recordingListener = null
        if (receiversRegistered) {
            try {
                context.unregisterReceiver(receiver)
            } catch (_: IllegalArgumentException) {
            }
            receiversRegistered = false
        }
        syncDeviceCallback()
    }

    private fun syncDeviceCallback() {
        val wanted = isActive || hasListeners
        if (wanted && !deviceCallbackRegistered) {
            deviceSnapshot = currentDeviceIds()
            audioManager.registerAudioDeviceCallback(deviceCallback, handler)
            deviceCallbackRegistered = true
        } else if (!wanted && deviceCallbackRegistered) {
            try {
                audioManager.unregisterAudioDeviceCallback(deviceCallback)
            } catch (_: RuntimeException) {
            }
            deviceCallbackRegistered = false
            cancel(pendingDeviceRefresh)
            pendingDeviceRefresh = null
        }
    }

    @Suppress("DEPRECATION")
    private fun startLegacySco() {
        if (scoRequested) {
            return
        }
        scoRequested = true
        scoConnected = false
        scoAttempts = 1
        audioManager.startBluetoothSco()
        audioManager.isBluetoothScoOn = true
        scheduleScoTimeout()
    }

    @Suppress("DEPRECATION")
    private fun scheduleScoTimeout() {
        cancel(scoTimeout)
        val work = Runnable {
            scoTimeout = null
            if (!scoRequested || scoConnected) {
                return@Runnable
            }
            if (scoAttempts < SCO_MAX_ATTEMPTS) {
                scoAttempts++
                log("sco retry attempt=$scoAttempts")
                audioManager.stopBluetoothSco()
                audioManager.startBluetoothSco()
                audioManager.isBluetoothScoOn = true
                scheduleScoTimeout()
                return@Runnable
            }
            log("sco failed, falling back")
            releaseLegacySco()
            bluetoothFailed = true
            applyRoute("scoFailed")
        }
        scoTimeout = work
        handler.postDelayed(work, SCO_TIMEOUT_MS)
    }

    @Suppress("DEPRECATION")
    private fun releaseLegacySco() {
        cancel(scoTimeout)
        scoTimeout = null
        if (!scoRequested) {
            return
        }
        audioManager.isBluetoothScoOn = false
        audioManager.stopBluetoothSco()
        scoRequested = false
        scoConnected = false
    }

    private fun setVolumeKeys(enabled: Boolean) {
        val stream = if (enabled) AudioManager.STREAM_VOICE_CALL else AudioManager.USE_DEFAULT_STREAM_TYPE
        val activity = activityProvider() ?: return
        activity.runOnUiThread { activity.volumeControlStream = stream }
    }

    private fun updateProximity() {
        proximity.update(isActive && currentRoute() == VoiceOutputRoute.Earpiece && activityProvider() != null)
    }

    private fun hasEarpiece(): Boolean {
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.S &&
            context.packageManager.hasSystemFeature(PackageManager.FEATURE_TELEPHONY)
    }

    private fun emitState(type: String) {
        if (hasListeners) {
            emit(state(type))
        }
    }

    private fun cancel(work: Runnable?) {
        work?.let(handler::removeCallbacks)
    }

    internal fun note(message: String) {
        log(message)
    }

    private fun log(message: String) {
        eventLog.add(message)
    }

    companion object {
        @Volatile
        private var instance: VoiceAudioSession? = null
        private val sinks = mutableListOf<(NativeVoiceSessionState) -> Unit>()
        private val mainHandler by lazy { Handler(Looper.getMainLooper()) }

        fun shared(context: Context): VoiceAudioSession {
            instance?.let { return it }
            synchronized(this) {
                instance?.let { return it }
                val thread = HandlerThread("FluxerVoiceAudio").apply { start() }
                val session = VoiceAudioSession(
                    context.applicationContext,
                    Handler(thread.looper),
                    emit = { event -> mainHandler.post { synchronized(sinks) { sinks.toList() }.forEach { it(event) } } },
                )
                instance = session
                return session
            }
        }

        fun addSink(session: VoiceAudioSession, sink: (NativeVoiceSessionState) -> Unit) {
            val count = synchronized(sinks) {
                sinks.add(sink)
                sinks.size
            }
            session.handler.post { session.hasListeners = count > 0 }
        }

        fun removeSink(session: VoiceAudioSession, sink: (NativeVoiceSessionState) -> Unit) {
            val count = synchronized(sinks) {
                sinks.remove(sink)
                sinks.size
            }
            session.handler.post { session.hasListeners = count > 0 }
        }
    }
}

@RequiresApi(Build.VERSION_CODES.S)
private class Api31Listeners(
    private val audioManager: AudioManager,
    private val executor: Executor,
    private val onMode: (Int) -> Unit,
    private val onDevice: (AudioDeviceInfo?) -> Unit,
) {
    private val modeListener = AudioManager.OnModeChangedListener { onMode(it) }
    private val deviceListener = AudioManager.OnCommunicationDeviceChangedListener { onDevice(it) }

    fun register() {
        audioManager.addOnModeChangedListener(executor, modeListener)
        audioManager.addOnCommunicationDeviceChangedListener(executor, deviceListener)
    }

    fun unregister() {
        try {
            audioManager.removeOnModeChangedListener(modeListener)
        } catch (_: RuntimeException) {
        }
        try {
            audioManager.removeOnCommunicationDeviceChangedListener(deviceListener)
        } catch (_: RuntimeException) {
        }
    }
}

@RequiresApi(Build.VERSION_CODES.Q)
private class RecordingListener(
    private val audioManager: AudioManager,
    private val handler: Handler,
    private val session: () -> Int?,
    private val onChanged: (Boolean, Int?) -> Unit,
) {
    private val callback = object : AudioManager.AudioRecordingCallback() {
        override fun onRecordingConfigChanged(configs: MutableList<AudioRecordingConfiguration>) = report(configs)
    }

    private fun report(configs: List<AudioRecordingConfiguration>) {
        val recordings = configs.map {
            RecordingInfo(
                source = it.clientAudioSource,
                session = it.clientAudioSessionId,
                silenced = it.isClientSilenced,
                deviceType = it.audioDevice?.type,
            )
        }
        val voice = selectVoiceRecording(recordings, session())
        onChanged(voice?.silenced == true, voice?.deviceType)
    }

    fun refresh() = report(audioManager.activeRecordingConfigurations)

    fun register() {
        audioManager.registerAudioRecordingCallback(callback, handler)
    }

    fun unregister() {
        try {
            audioManager.unregisterAudioRecordingCallback(callback)
        } catch (_: RuntimeException) {
        }
    }
}
