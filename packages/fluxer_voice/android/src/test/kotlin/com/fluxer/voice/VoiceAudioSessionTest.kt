package com.fluxer.voice

import android.Manifest
import android.app.Application
import android.content.Context
import android.content.Intent
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.telecom.CallAudioState
import android.telephony.TelephonyManager
import com.hiennv.flutter_callkit_incoming.CallkitConnection
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.shadows.AudioDeviceInfoBuilder
import org.robolectric.shadows.ShadowBuild
import org.robolectric.shadows.ShadowLooper
import org.robolectric.util.ReflectionHelpers
import java.util.concurrent.TimeUnit

private class FakeWifiLock : VoiceWifiLock {
    override var isHeld: Boolean = false

    override fun acquire() {
        isHeld = true
    }

    override fun release() {
        isHeld = false
    }
}

private class FakeKeepalive : VoiceKeepalive {
    override var isPlaying: Boolean = false

    override fun start() {
        isPlaying = true
    }

    override fun stop() {
        isPlaying = false
    }
}

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [Build.VERSION_CODES.S])
class VoiceAudioSessionTest {
    private lateinit var context: Context
    private lateinit var audioManager: AudioManager
    private lateinit var speaker: AudioDeviceInfo
    private lateinit var earpiece: AudioDeviceInfo
    private lateinit var session: VoiceAudioSession
    private val keepalive = FakeKeepalive()
    private val wifiLock = FakeWifiLock()
    private var now = 0L
    private var calls: List<CallkitConnection> = emptyList()
    private val events = mutableListOf<NativeVoiceSessionState>()
    private val telecomRequests = mutableListOf<Pair<String, VoiceOutputRoute>>()
    private val leftCalls = mutableListOf<String>()
    private val hangUps = mutableListOf<String>()
    private val endedHolds = mutableListOf<String>()

    @Before
    fun setUp() {
        context = RuntimeEnvironment.getApplication()
        audioManager = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        speaker = device(AudioDeviceInfo.TYPE_BUILTIN_SPEAKER, id = 1)
        earpiece = device(AudioDeviceInfo.TYPE_BUILTIN_EARPIECE, id = 2)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            shadowOf(audioManager).setAvailableCommunicationDevices(listOf(speaker, earpiece))
        }
        session = VoiceAudioSession(
            context,
            Handler(Looper.getMainLooper()),
            emit = { events.add(it) },
            clock = { now },
            connections = { calls },
            registerPlatformListeners = false,
            keepalive = keepalive,
            wifiLock = wifiLock,
            telecomRequest = { connection, route, _, _ -> telecomRequests.add(connection.callId to route) },
            leaveTelecom = { connection ->
                leftCalls.add(connection.callId)
                leaveTelecomCall(connection)
                calls = calls - connection
            },
            reportHangUp = { hangUps.add(it) },
            reportHoldOver = { endedHolds.add(it) },
        )
    }

    @After
    fun tearDown() {
        FluxerRouteOwnership.holdsRoute = false
        audioManager.mode = AudioManager.MODE_NORMAL
        CallkitConnection.clearAll()
    }

    private fun device(type: Int, id: Int, name: String = ""): AudioDeviceInfo {
        val device = AudioDeviceInfoBuilder.newBuilder().setType(type).build()
        val port = ReflectionHelpers.getField<Any>(device, "mPort")
        val handle = ReflectionHelpers.getField<Any>(port, "mHandle")
        ReflectionHelpers.setField(handle, "mId", id)
        ReflectionHelpers.setField(port, "mName", name)
        return device
    }

    private fun idle(ms: Long) {
        var remaining = ms
        while (remaining > 0) {
            val step = minOf(50L, remaining)
            now += step
            ShadowLooper.idleMainLooper(step, TimeUnit.MILLISECONDS)
            remaining -= step
        }
    }

    private fun activate(route: VoiceOutputRoute, explicit: Boolean = true) {
        session.setPreferredRoute(route, null, explicit)
        session.acquire("call")
        idle(2_500)
    }

    private fun drift(to: AudioDeviceInfo) {
        audioManager.setCommunicationDevice(to)
        session.onCommunicationDeviceChanged(to)
        idle(400)
    }

    @Test
    fun systemMoveRightAfterOurOwnChangeIsStillReasserted() {
        activate(VoiceOutputRoute.Earpiece)
        session.refreshRoute("test")

        drift(speaker)

        assertEquals(2, audioManager.communicationDevice?.id)
    }

    @Test
    fun activationClaimsCommunicationModeFocusRouteAndKeepalive() {
        activate(VoiceOutputRoute.Earpiece)

        assertEquals(AudioManager.MODE_IN_COMMUNICATION, audioManager.mode)
        assertEquals(AudioDeviceInfo.TYPE_BUILTIN_EARPIECE, audioManager.communicationDevice?.type)
        assertTrue(FluxerRouteOwnership.holdsRoute)
        assertTrue(keepalive.isPlaying)
        assertEquals(
            android.media.AudioAttributes.USAGE_VOICE_COMMUNICATION,
            shadowOf(audioManager).lastAudioFocusRequest.audioFocusRequest.audioAttributes.usage,
        )
        assertEquals(
            AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK,
            shadowOf(audioManager).lastAudioFocusRequest.audioFocusRequest.focusGain,
        )
    }

    @Test
    fun communicationModeIsClaimedEvenWhenAlreadySet() {
        audioManager.mode = AudioManager.MODE_IN_COMMUNICATION
        activate(VoiceOutputRoute.Earpiece)

        session.release("call")

        assertEquals(AudioManager.MODE_NORMAL, audioManager.mode)
    }

    @Test
    fun sessionStaysActiveUntilTheLastOwnerReleases() {
        activate(VoiceOutputRoute.Speaker)
        session.acquire("hotswap")

        session.release("call")
        assertTrue(session.isActive)
        assertEquals(AudioManager.MODE_IN_COMMUNICATION, audioManager.mode)

        session.release("hotswap")
        assertFalse(session.isActive)
        assertEquals(AudioManager.MODE_NORMAL, audioManager.mode)
        assertNull(audioManager.communicationDevice)
        assertFalse(FluxerRouteOwnership.holdsRoute)
        assertFalse(keepalive.isPlaying)
    }

    @Test
    fun microphoneMuteIsRestoredOnRelease() {
        audioManager.isMicrophoneMute = true
        activate(VoiceOutputRoute.Speaker)
        assertFalse(audioManager.isMicrophoneMute)

        session.release("call")

        assertTrue(audioManager.isMicrophoneMute)
        audioManager.isMicrophoneMute = false
    }

    @Test
    fun releasingAnUnknownOwnerDoesNothing() {
        activate(VoiceOutputRoute.Speaker)
        session.release("micTest")
        assertTrue(session.isActive)
    }

    @Test
    fun preferredRouteIsStoredWhileInactiveAndAppliedOnActivation() {
        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, true)
        assertNull(audioManager.communicationDevice)

        session.acquire("call")
        assertEquals(2, audioManager.communicationDevice?.id)

        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)
        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun missingBluetoothFallsBackToTheBuiltInDefault() {
        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, true)
        session.setPreferredRoute(VoiceOutputRoute.Bluetooth, 9, false)
        session.acquire("call")

        assertEquals(2, audioManager.communicationDevice?.id)
    }

    @Test
    fun watchesAreSkippedUnlessPickedExplicitly() {
        val watch = device(AudioDeviceInfo.TYPE_BLUETOOTH_SCO, id = 5, name = "Galaxy Watch6")
        shadowOf(audioManager).setAvailableCommunicationDevices(listOf(speaker, earpiece, watch))

        activate(VoiceOutputRoute.Bluetooth, explicit = false)
        assertEquals(1, audioManager.communicationDevice?.id)

        session.setPreferredRoute(VoiceOutputRoute.Bluetooth, 5, true)
        assertEquals(5, audioManager.communicationDevice?.id)
    }

    @Test
    fun explicitRouteIsReassertedWhenTheSystemMovesIt() {
        activate(VoiceOutputRoute.Earpiece)

        drift(speaker)

        assertEquals(2, audioManager.communicationDevice?.id)
    }

    @Test
    fun automaticRouteFollowsTheSystemInsteadOfFighting() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Earpiece, explicit = false)

        drift(speaker)

        assertEquals(1, audioManager.communicationDevice?.id)
        assertEquals(NativeVoiceRoute.SPEAKER, events.last().route)
    }

    @Test
    fun droppedModeIsReasserted() {
        activate(VoiceOutputRoute.Speaker)
        audioManager.mode = AudioManager.MODE_NORMAL

        session.onModeChanged(AudioManager.MODE_NORMAL)
        idle(400)

        assertEquals(AudioManager.MODE_IN_COMMUNICATION, audioManager.mode)
    }

    @Test
    fun cellularCallModeIsNotFoughtAndRoutingResumesAfter() {
        activate(VoiceOutputRoute.Earpiece)

        session.onModeChanged(AudioManager.MODE_IN_CALL)
        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)
        idle(400)
        assertEquals(2, audioManager.communicationDevice?.id)

        session.onModeChanged(AudioManager.MODE_NORMAL)
        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun routingResumesWhenTheCellularCallHandsTheModeBackToUs() {
        activate(VoiceOutputRoute.Earpiece)

        session.onModeChanged(AudioManager.MODE_RINGTONE)
        session.onModeChanged(AudioManager.MODE_IN_CALL)
        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)
        idle(400)
        assertEquals(2, audioManager.communicationDevice?.id)

        session.onModeChanged(AudioManager.MODE_IN_COMMUNICATION)
        assertEquals(1, audioManager.communicationDevice?.id)
        assertFalse(session.diagnostics().contains("waitingForExternalCall=true"))

        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, true)
        assertEquals(2, audioManager.communicationDevice?.id)
    }

    @Test
    fun releaseRestoresNormalModeEvenIfActivatedWhileRinging() {
        audioManager.mode = AudioManager.MODE_RINGTONE
        session.acquire("call")
        session.onModeChanged(AudioManager.MODE_NORMAL)
        idle(400)

        session.release("call")

        assertEquals(AudioManager.MODE_NORMAL, audioManager.mode)
    }

    @Test
    fun wifiLockIsHeldOnlyWhileTheSessionIsActive() {
        assertFalse(wifiLock.isHeld)
        activate(VoiceOutputRoute.Speaker)
        assertTrue(wifiLock.isHeld)

        session.release("call")

        assertFalse(wifiLock.isHeld)
    }

    @Test
    fun cappedReassertIsRetriedAfterTheWindow() {
        activate(VoiceOutputRoute.Earpiece)
        repeat(10) { drift(speaker) }
        audioManager.setCommunicationDevice(speaker)

        assertTrue(session.diagnostics(), session.diagnostics().contains("reassert capped"))

        idle(10_000)
        assertEquals(2, audioManager.communicationDevice?.id)
    }

    @Test
    fun focusLossNoLongerBlocksRouting() {
        activate(VoiceOutputRoute.Earpiece)
        session.onFocusChange(AudioManager.AUDIOFOCUS_LOSS)

        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)

        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun focusLostToAnotherAppIsNotTakenBack() {
        activate(VoiceOutputRoute.Earpiece)
        val claimed = shadowOf(audioManager).lastAudioFocusRequest
        session.onFocusChange(AudioManager.AUDIOFOCUS_LOSS)

        idle(3_000)
        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)
        session.refreshRoute("test")
        idle(3_000)

        assertTrue(claimed === shadowOf(audioManager).lastAudioFocusRequest)
        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun regainedFocusForcesTheRouteAgain() {
        activate(VoiceOutputRoute.Earpiece)
        session.onFocusChange(AudioManager.AUDIOFOCUS_LOSS_TRANSIENT)
        audioManager.setCommunicationDevice(speaker)

        session.onFocusChange(AudioManager.AUDIOFOCUS_GAIN)

        assertEquals(2, audioManager.communicationDevice?.id)
    }

    @Test
    fun telecomTakesOverWithoutTouchingModeOrDevice() {
        activate(VoiceOutputRoute.Earpiece, explicit = false)
        calls = listOf(CallkitConnection(context, "live", Bundle()))

        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, false)

        assertNull(audioManager.communicationDevice)
        assertEquals(AudioManager.MODE_IN_COMMUNICATION, audioManager.mode)
        assertTrue(session.diagnostics(), session.diagnostics().contains("telecomOwnsRoute=true"))

        audioManager.setCommunicationDevice(speaker)
        session.onCommunicationDeviceChanged(speaker)
        idle(400)
        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun routeIsReclaimedWhenTheTelecomCallEnds() {
        activate(VoiceOutputRoute.Earpiece)
        calls = listOf(CallkitConnection(context, "live", Bundle()))
        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, true)
        calls = emptyList()
        audioManager.mode = AudioManager.MODE_NORMAL

        session.onModeChanged(AudioManager.MODE_NORMAL)

        assertEquals(AudioManager.MODE_IN_COMMUNICATION, audioManager.mode)
        assertEquals(2, audioManager.communicationDevice?.id)
    }

    @Test
    fun routeIsReclaimedWhenTheTelecomCallVanishesWithoutAModeChange() {
        activate(VoiceOutputRoute.Speaker)
        calls = listOf(CallkitConnection(context, "live", Bundle()))
        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)
        assertTrue(session.diagnostics(), session.diagnostics().contains("telecomOwnsRoute=true"))
        calls = emptyList()
        audioManager.setCommunicationDevice(earpiece)

        idle(1_500)

        assertTrue(session.diagnostics(), session.diagnostics().contains("telecomOwnsRoute=false"))
        assertEquals(AudioManager.MODE_IN_COMMUNICATION, audioManager.mode)
        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun communicationDeviceChangeReclaimsTheRouteOnceTelecomIsGone() {
        activate(VoiceOutputRoute.Speaker)
        calls = listOf(CallkitConnection(context, "live", Bundle()))
        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)
        calls = emptyList()
        audioManager.setCommunicationDevice(earpiece)

        session.onCommunicationDeviceChanged(earpiece)

        assertTrue(session.diagnostics(), session.diagnostics().contains("telecomEnded"))
        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun telecomWatchStopsAfterRelease() {
        activate(VoiceOutputRoute.Speaker)
        calls = listOf(CallkitConnection(context, "live", Bundle()))
        session.setPreferredRoute(VoiceOutputRoute.Speaker, null, true)
        session.release("call")
        calls = emptyList()

        idle(2_000)

        assertFalse(session.diagnostics(), session.diagnostics().contains("telecomEnded"))
        assertNull(audioManager.communicationDevice)
    }

    @Test
    fun repeatingTheSamePreferredRouteDoesNotResetTheReassertCap() {
        activate(VoiceOutputRoute.Earpiece)
        repeat(10) {
            drift(speaker)
            session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, true)
            idle(400)
        }

        assertTrue(session.diagnostics(), session.diagnostics().contains("changed=false"))
        assertTrue(session.diagnostics(), session.diagnostics().contains("reassert capped"))
    }

    @Test
    fun silencedMicrophoneIsEmitted() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)

        session.onRecordingChanged(true, AudioDeviceInfo.TYPE_BUILTIN_MIC)

        assertEquals("micSilenced", events.last().type)
        assertEquals(true, events.last().micSilenced)
    }

    @Test
    fun statesAreOnlyEmittedWhileSomeoneListens() {
        activate(VoiceOutputRoute.Speaker)
        assertTrue(events.isEmpty())

        session.hasListeners = true
        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, true)

        assertEquals("routeChanged", events.last().type)
        assertEquals(NativeVoiceRoute.EARPIECE, events.last().route)
        assertEquals(listOf(NativeVoiceRoute.SPEAKER, NativeVoiceRoute.EARPIECE), events.last().routes)
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    @Suppress("DEPRECATION")
    fun legacyBluetoothFallsBackWhenTheHeadsetNeverConnects() {
        val headset = device(AudioDeviceInfo.TYPE_BLUETOOTH_SCO, id = 7)
        shadowOf(audioManager).setOutputDevices(listOf(speaker, earpiece, headset))

        session.setPreferredRoute(VoiceOutputRoute.Bluetooth, null, true)
        session.acquire("call")
        assertTrue(audioManager.isBluetoothScoOn)

        idle(8_500)

        assertFalse(audioManager.isBluetoothScoOn)
        assertTrue(session.diagnostics(), session.diagnostics().contains("failed:true"))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    @Suppress("DEPRECATION")
    fun legacyBluetoothStaysWhenTheHeadsetConnects() {
        val headset = device(AudioDeviceInfo.TYPE_BLUETOOTH_SCO, id = 7)
        shadowOf(audioManager).setOutputDevices(listOf(speaker, earpiece, headset))

        session.setPreferredRoute(VoiceOutputRoute.Bluetooth, null, true)
        session.acquire("call")
        session.onScoState(AudioManager.SCO_AUDIO_STATE_CONNECTED)
        idle(8_500)

        assertTrue(audioManager.isBluetoothScoOn)
        assertTrue(session.diagnostics(), session.diagnostics().contains("connected:true"))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    @Suppress("DEPRECATION")
    fun legacyBluetoothRestartsAfterTheLinkDrops() {
        val headset = device(AudioDeviceInfo.TYPE_BLUETOOTH_SCO, id = 7)
        shadowOf(audioManager).setOutputDevices(listOf(speaker, earpiece, headset))
        session.setPreferredRoute(VoiceOutputRoute.Bluetooth, null, true)
        session.acquire("call")
        session.onScoState(AudioManager.SCO_AUDIO_STATE_CONNECTED)

        session.onScoState(AudioManager.SCO_AUDIO_STATE_DISCONNECTED)
        idle(400)

        assertTrue(audioManager.isBluetoothScoOn)
        assertTrue(session.diagnostics(), session.diagnostics().contains("requested:true/connected:false"))
    }

    @Test
    fun bluetoothConnectPermissionFollowsTheRuntimeGrant() {
        val app = context as Application
        shadowOf(app).denyPermissions(Manifest.permission.BLUETOOTH_CONNECT)
        assertFalse(hasBluetoothConnectPermission(context))

        shadowOf(app).grantPermissions(Manifest.permission.BLUETOOTH_CONNECT)
        assertTrue(hasBluetoothConnectPermission(context))
    }

    @Test
    fun explicitBluetoothUnderTelecomSurvivesMissingBluetoothPermission() {
        val car = device(AudioDeviceInfo.TYPE_BLUETOOTH_SCO, id = 7, name = "Car")
        shadowOf(audioManager).setAvailableCommunicationDevices(listOf(speaker, earpiece, car))
        shadowOf(context as Application).denyPermissions(Manifest.permission.BLUETOOTH_CONNECT)
        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, false)
        session.acquire("call")
        idle(2_500)
        calls = listOf(CallkitConnection(context, "live", Bundle()))

        session.setPreferredRoute(VoiceOutputRoute.Bluetooth, 7, true)
        idle(400)

        assertTrue(session.isActive)
        assertTrue(session.diagnostics(), session.diagnostics().contains("telecomOwnsRoute=true"))
    }

    private fun buds(id: Int = 9, type: Int = AudioDeviceInfo.TYPE_BLE_HEADSET): AudioDeviceInfo {
        val buds = device(type, id = id, name = "Buds")
        shadowOf(audioManager).setAvailableCommunicationDevices(listOf(speaker, earpiece, buds))
        return buds
    }

    private fun setTelecomRoute(connection: CallkitConnection, route: Int) {
        val state = CallAudioState(
            false,
            route,
            CallAudioState.ROUTE_EARPIECE or
                CallAudioState.ROUTE_SPEAKER or
                CallAudioState.ROUTE_BLUETOOTH,
        )
        ReflectionHelpers.callInstanceMethod<Unit>(
            connection,
            "setCallAudioState",
            ReflectionHelpers.ClassParameter.from(CallAudioState::class.java, state),
        )
    }

    @Test
    fun automaticBluetoothIsPushedBackWhenTheSystemMovesItToThePhone() {
        val buds = buds()
        activate(VoiceOutputRoute.Bluetooth, explicit = false)
        assertEquals(buds.id, audioManager.communicationDevice?.id)

        drift(speaker)

        assertEquals(buds.id, audioManager.communicationDevice?.id)
        assertTrue(session.diagnostics(), session.diagnostics().contains("autoBluetooth pushBack"))
    }

    @Test
    fun automaticBluetoothFollowsOnceTheBudsAreGone() {
        buds()
        activate(VoiceOutputRoute.Bluetooth, explicit = false)
        shadowOf(audioManager).setAvailableCommunicationDevices(listOf(speaker, earpiece))

        drift(speaker)

        assertEquals(speaker.id, audioManager.communicationDevice?.id)
        assertFalse(session.diagnostics(), session.diagnostics().contains("autoBluetooth pushBack"))
    }

    @Test
    fun automaticBluetoothGivesUpAfterItsBudgetAndRetriesAfterADeviceChange() {
        val buds = buds()
        activate(VoiceOutputRoute.Bluetooth, explicit = false)
        repeat(3) { drift(speaker) }
        assertEquals(buds.id, audioManager.communicationDevice?.id)

        drift(speaker)

        assertEquals(1, audioManager.communicationDevice?.id)
        assertTrue(session.diagnostics(), session.diagnostics().contains("autoBluetooth gave up"))

        context.sendBroadcast(Intent(AudioManager.ACTION_AUDIO_BECOMING_NOISY))
        idle(400)
        assertEquals(buds.id, audioManager.communicationDevice?.id)

        drift(speaker)

        assertEquals(buds.id, audioManager.communicationDevice?.id)
        assertTrue(session.diagnostics(), session.diagnostics().contains("gaveUp:false"))
    }

    @Test
    fun automaticBluetoothUnderTelecomAsksTelecomForBluetooth() {
        buds()
        activate(VoiceOutputRoute.Bluetooth, explicit = false)
        val connection = CallkitConnection(context, "live", Bundle())
        setTelecomRoute(connection, CallAudioState.ROUTE_EARPIECE)
        calls = listOf(connection)

        session.refreshRoute("test")

        assertEquals(listOf("live" to VoiceOutputRoute.Bluetooth), telecomRequests)
        assertNull(audioManager.communicationDevice)
    }

    @Test
    fun automaticBluetoothUnderTelecomIsPushedBackByTheWatchWithinBudget() {
        buds()
        activate(VoiceOutputRoute.Bluetooth, explicit = false)
        val connection = CallkitConnection(context, "live", Bundle())
        setTelecomRoute(connection, CallAudioState.ROUTE_BLUETOOTH)
        calls = listOf(connection)
        session.refreshRoute("test")
        assertTrue(telecomRequests.isEmpty())

        setTelecomRoute(connection, CallAudioState.ROUTE_SPEAKER)
        idle(12_000)

        assertEquals(3, telecomRequests.size)
        assertTrue(session.diagnostics(), session.diagnostics().contains("autoBluetooth gave up"))
    }

    @Test
    fun telecomIsGivenTimeToFinishMovingToBluetooth() {
        buds()
        activate(VoiceOutputRoute.Bluetooth, explicit = false)
        val connection = CallkitConnection(context, "live", Bundle())
        setTelecomRoute(connection, CallAudioState.ROUTE_EARPIECE)
        calls = listOf(connection)
        session.refreshRoute("test")
        assertEquals(1, telecomRequests.size)

        idle(2_500)

        assertEquals(1, telecomRequests.size)
    }

    @Test
    fun explicitSpeakerUnderTelecomIsNotPulledToBluetooth() {
        buds()
        activate(VoiceOutputRoute.Speaker, explicit = true)
        val connection = CallkitConnection(context, "live", Bundle())
        setTelecomRoute(connection, CallAudioState.ROUTE_SPEAKER)
        calls = listOf(connection)

        session.refreshRoute("test")
        idle(3_000)

        assertTrue(telecomRequests.all { it.second == VoiceOutputRoute.Speaker })
    }

    @Test
    fun builtInMicrophoneOnBluetoothIsReportedAsAMismatch() {
        buds()
        session.hasListeners = true
        activate(VoiceOutputRoute.Bluetooth, explicit = false)

        session.onRecordingChanged(false, AudioDeviceInfo.TYPE_BUILTIN_MIC)

        assertEquals("recordingChanged", events.last().type)
        assertEquals(true, events.last().inputMismatch)

        session.onRecordingChanged(false, AudioDeviceInfo.TYPE_BLE_HEADSET)

        assertEquals(false, events.last().inputMismatch)
    }

    @Test
    fun builtInMicrophoneOnTheSpeakerIsNotAMismatch() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)

        session.onRecordingChanged(false, AudioDeviceInfo.TYPE_BUILTIN_MIC)

        assertEquals(false, events.last().inputMismatch)
    }

    private fun handOffToTelecom(): CallkitConnection {
        val connection = CallkitConnection(context, "live", Bundle())
        connection.setActive()
        calls = listOf(connection)
        session.refreshRoute("telecomActive")
        return connection
    }

    private fun speakerCallOnTelecom(telecomRoute: Int, device: AudioDeviceInfo?): CallkitConnection {
        activate(VoiceOutputRoute.Speaker)
        val connection = CallkitConnection(context, "live", Bundle())
        connection.setActive()
        setTelecomRoute(connection, telecomRoute)
        calls = listOf(connection)
        session.onTelecomActivated()
        device?.let(audioManager::setCommunicationDevice)
        telecomRequests.clear()
        return connection
    }

    @Test
    fun speakerThatTelecomOnlyClaimsIsRequestedAgainThroughTheEarpiece() {
        speakerCallOnTelecom(CallAudioState.ROUTE_SPEAKER, earpiece)

        idle(2_500)

        assertEquals(
            listOf("live" to VoiceOutputRoute.Earpiece, "live" to VoiceOutputRoute.Speaker),
            telecomRequests,
        )
        assertTrue(leftCalls.isEmpty())
    }

    @Test
    fun speakerIsTakenBackFromTelecomWhenItNeverMoves() {
        speakerCallOnTelecom(CallAudioState.ROUTE_EARPIECE, earpiece)

        idle(10_000)

        assertEquals(4, telecomRequests.size)
        assertEquals(listOf("live"), leftCalls)
        assertNull(CallkitConnection.find("live"))
        assertEquals(speaker.id, audioManager.communicationDevice?.id)
        assertEquals(AudioManager.MODE_IN_COMMUNICATION, audioManager.mode)
        assertTrue(hangUps.isEmpty())
        assertTrue(session.diagnostics(), session.diagnostics().contains("telecomOwnsRoute=false"))
    }

    @Test
    fun laterCallsRetryOnlyOnceAfterTelecomFailedToMoveToTheSpeaker() {
        speakerCallOnTelecom(CallAudioState.ROUTE_EARPIECE, earpiece)
        idle(10_000)
        session.release("call")
        leftCalls.clear()

        speakerCallOnTelecom(CallAudioState.ROUTE_EARPIECE, earpiece)
        idle(5_000)

        assertEquals(2, telecomRequests.size)
        assertEquals(listOf("live"), leftCalls)
        assertEquals(speaker.id, audioManager.communicationDevice?.id)
    }

    @Test
    fun shortSpeakerLossesInALongCallNeverTakeItFromTelecom() {
        speakerCallOnTelecom(CallAudioState.ROUTE_SPEAKER, speaker)
        idle(12_000)

        repeat(5) {
            audioManager.setCommunicationDevice(earpiece)
            idle(1_500)
            audioManager.setCommunicationDevice(speaker)
            idle(12_000)
        }

        assertEquals(10, telecomRequests.size)
        assertTrue(leftCalls.isEmpty())
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    @Suppress("DEPRECATION")
    fun legacySpeakerIsTakenBackFromTelecomWhenItNeverMoves() {
        speakerCallOnTelecom(CallAudioState.ROUTE_EARPIECE, null)
        audioManager.isSpeakerphoneOn = false

        idle(10_000)

        assertEquals(listOf("live"), leftCalls)
        assertTrue(audioManager.isSpeakerphoneOn)
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    @Suppress("DEPRECATION")
    fun legacySpeakerThatIsOnStaysWithTelecom() {
        speakerCallOnTelecom(CallAudioState.ROUTE_EARPIECE, null)
        audioManager.isSpeakerphoneOn = true

        idle(10_000)

        assertTrue(telecomRequests.isEmpty())
        assertTrue(leftCalls.isEmpty())
    }

    @Test
    fun workingSpeakerStaysWithTelecom() {
        speakerCallOnTelecom(CallAudioState.ROUTE_SPEAKER, speaker)

        idle(10_000)

        assertTrue(telecomRequests.isEmpty())
        assertTrue(leftCalls.isEmpty())
    }

    @Test
    fun headsetPickedInTheSystemIsNotTreatedAsAStuckSpeaker() {
        speakerCallOnTelecom(CallAudioState.ROUTE_BLUETOOTH, earpiece)

        idle(10_000)

        assertTrue(telecomRequests.isEmpty())
        assertTrue(leftCalls.isEmpty())
    }

    @Test
    fun chosenEarpieceStaysWithTelecom() {
        val connection = speakerCallOnTelecom(CallAudioState.ROUTE_EARPIECE, earpiece)
        session.setPreferredRoute(VoiceOutputRoute.Earpiece, null, true)
        telecomRequests.clear()

        idle(10_000)

        assertTrue(telecomRequests.isEmpty())
        assertTrue(leftCalls.isEmpty())
        assertEquals(connection, CallkitConnection.find("live"))
    }

    @Test
    fun heldCallIsNotTakenFromTelecom() {
        speakerCallOnTelecom(CallAudioState.ROUTE_EARPIECE, earpiece).setOnHold()

        idle(10_000)

        assertTrue(telecomRequests.isEmpty())
        assertTrue(leftCalls.isEmpty())
    }

    private fun setMode(mode: Int) {
        audioManager.mode = mode
        session.onModeChanged(mode)
    }

    private fun systemMute(muted: Boolean) {
        audioManager.isMicrophoneMute = muted
        context.sendBroadcast(Intent(AudioManager.ACTION_MICROPHONE_MUTE_CHANGED))
        ShadowLooper.idleMainLooper()
    }

    private fun telecomCallWithHeadset(
        settledMs: Long = 9_000,
        route: Int = CallAudioState.ROUTE_BLUETOOTH,
    ): CallkitConnection {
        buds()
        activate(VoiceOutputRoute.Speaker)
        return handOffToTelecom().also {
            setTelecomRoute(it, route)
            idle(settledMs)
        }
    }

    private fun drop(connection: CallkitConnection) {
        connection.onDisconnect()
        calls = calls.filter { it !== connection }
        idle(2_000)
    }

    @Test
    fun hangingUpFromAHeadsetIsReportedOnce() {
        drop(telecomCallWithHeadset())
        idle(3_000)

        assertEquals(listOf("live"), hangUps)
        assertTrue(session.diagnostics(), session.diagnostics().contains("verdict=UserHungUp"))
    }

    @Test
    fun hangingUpOneOfTwoCallsIsReported() {
        val connection = telecomCallWithHeadset()
        calls = listOf(connection, CallkitConnection(context, "other", Bundle()))
        idle(1_100)

        drop(connection)

        assertEquals(listOf("live"), hangUps)
    }

    @Test
    fun aRejectedOrVanishedCallIsNotAHangUp() {
        val rejected = telecomCallWithHeadset()
        rejected.onReject()
        calls = emptyList()
        idle(2_000)
        handOffToTelecom()
        idle(9_000)
        calls = emptyList()
        idle(2_000)

        assertTrue(hangUps.isEmpty())
    }

    @Test
    fun aSamsungDropWithoutAHeadsetKeepsTheVoiceCallAndTakesTheRouteBack() {
        ShadowBuild.setManufacturer("samsung")
        activate(VoiceOutputRoute.Speaker)
        val connection = handOffToTelecom()
        idle(9_000)

        drop(connection)

        assertTrue(hangUps.isEmpty())
        assertTrue(session.diagnostics(), session.diagnostics().contains("verdict=NoHangUpDevice"))
        assertTrue(session.diagnostics(), session.diagnostics().contains("telecomOwnsRoute=false"))
        assertEquals(1, audioManager.communicationDevice?.id)
    }

    @Test
    fun aSamsungDropWithAWatchThatDoesNotPlayTheCallIsNotAHangUp() {
        ShadowBuild.setManufacturer("samsung")

        drop(telecomCallWithHeadset(route = CallAudioState.ROUTE_SPEAKER))

        assertTrue(hangUps.isEmpty())
        assertTrue(session.diagnostics(), session.diagnostics().contains("verdict=NoHangUpDevice"))
    }

    @Test
    fun aSystemDropSoonAfterTheHandoffIsNotAHangUp() {
        drop(telecomCallWithHeadset(settledMs = 2_100))

        assertTrue(hangUps.isEmpty())
    }

    @Test
    fun aSystemDropForAnotherCallThatShowsUpLateIsNotAHangUp() {
        val connection = telecomCallWithHeadset()
        connection.onDisconnect()
        calls = emptyList()
        session.onModeChanged(AudioManager.MODE_NORMAL)
        idle(200)
        audioManager.mode = AudioManager.MODE_IN_CALL
        idle(2_000)

        assertTrue(hangUps.isEmpty())
    }

    @Test
    fun aHeldCallThatIsDroppedResumesOnceThePhoneCallIsOver() {
        val connection = telecomCallWithHeadset()
        connection.setOnHold()
        setMode(AudioManager.MODE_IN_CALL)
        idle(1_100)

        drop(connection)
        assertTrue(hangUps.isEmpty())
        assertTrue(endedHolds.isEmpty())

        setMode(AudioManager.MODE_NORMAL)
        idle(1_100)
        assertEquals(listOf("live"), endedHolds)
    }

    @Test
    fun aSystemMuteIsReportedOnceItIsStableAndCanBeCleared() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        assertEquals(false, events.last().microphoneMuted)

        systemMute(true)
        idle(500)
        assertEquals(false, events.last().microphoneMuted)
        idle(150)
        assertEquals("microphoneMuted", events.last().type)
        assertEquals(true, events.last().microphoneMuted)

        session.clearMicrophoneMute()
        assertFalse(audioManager.isMicrophoneMute)
        assertEquals(false, events.last().microphoneMuted)
    }

    @Test
    fun aMuteThatFlickersDuringTheHandoffIsIgnored() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        handOffToTelecom()

        systemMute(true)
        idle(1_000)
        systemMute(false)
        idle(3_000)

        assertTrue(events.none { it.microphoneMuted == true })
    }

    @Test
    fun aMuteThatKeepsComingBackIsClearedOnceMoreAndThenShown() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        systemMute(true)
        idle(700)
        session.clearMicrophoneMute()
        events.clear()

        systemMute(true)
        idle(700)
        assertFalse(audioManager.isMicrophoneMute)
        assertTrue(events.none { it.microphoneMuted == true })
        systemMute(true)
        idle(700)
        assertEquals(true, events.last().microphoneMuted)

        session.clearMicrophoneMute()
        assertFalse(audioManager.isMicrophoneMute)
        assertEquals(false, events.last().microphoneMuted)
    }

    @Test
    fun aPhoneCallThatLiftsTheMuteDoesNotUnmute() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        idle(2_000)
        systemMute(true)
        idle(700)
        assertEquals(true, events.last().microphoneMuted)

        setMode(AudioManager.MODE_IN_CALL)
        systemMute(false)
        idle(5_000)
        assertEquals(true, events.last().microphoneMuted)
        assertEquals(true, events.last().externalCall)

        setMode(AudioManager.MODE_NORMAL)
        idle(5_000)
        assertEquals(false, events.last().microphoneMuted)
    }

    @Test
    fun aSystemMuteThroughTelecomIsFoundWithoutABroadcast() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        handOffToTelecom()
        idle(2_000)

        audioManager.isMicrophoneMute = true
        idle(1_800)

        assertEquals(true, events.last().microphoneMuted)
        audioManager.isMicrophoneMute = false
    }

    @Test
    fun takingAndReleasingTheMicrophoneIsNotASystemMute() {
        session.hasListeners = true
        audioManager.isMicrophoneMute = true
        activate(VoiceOutputRoute.Speaker)
        session.release("call")
        session.clearMicrophoneMute()

        assertTrue(audioManager.isMicrophoneMute)
        assertTrue(events.none { it.microphoneMuted == true })
        audioManager.isMicrophoneMute = false
    }

    @Test
    fun aPhoneCallWithoutTelecomIsReportedOnceItIsStableAndUntilItEnds() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)

        setMode(AudioManager.MODE_RINGTONE)
        setMode(AudioManager.MODE_IN_CALL)
        idle(400)
        assertTrue(events.none { it.externalCall == true })
        idle(200)
        assertEquals(true, events.last().externalCall)
        setMode(AudioManager.MODE_NORMAL)
        assertEquals(false, events.last().externalCall)
    }

    @Test
    fun aPhoneCallThatEndsWithoutAnEventIsNoticed() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        setMode(AudioManager.MODE_IN_CALL)
        idle(600)
        assertEquals(true, events.last().externalCall)

        audioManager.mode = AudioManager.MODE_NORMAL
        idle(1_100)

        assertEquals(false, events.last().externalCall)
    }

    @Test
    fun ourOwnTelecomCallInPhoneModeIsNotAPhoneCall() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        handOffToTelecom()

        setMode(AudioManager.MODE_IN_CALL)
        idle(5_000)

        assertTrue(events.none { it.externalCall == true })
    }

    @Test
    fun aHoldWithoutAPhoneCallIsNotAPhoneCall() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        handOffToTelecom().setOnHold()

        idle(5_000)

        assertTrue(events.none { it.externalCall == true })
    }

    @Test
    fun aHoldForAPhoneCallCountsUntilWeResume() {
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)
        val connection = handOffToTelecom()
        connection.setOnHold()
        setMode(AudioManager.MODE_IN_CALL)
        idle(600)
        assertEquals(true, events.last().externalCall)

        connection.setActive()
        idle(1_100)
        assertEquals(false, events.last().externalCall)
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    fun aPhoneCallIsFoundAfterFocusLossOnOlderVersions() {
        val telephony = context.getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
        shadowOf(telephony).setCallState(TelephonyManager.CALL_STATE_OFFHOOK)
        session.hasListeners = true
        activate(VoiceOutputRoute.Speaker)

        audioManager.mode = AudioManager.MODE_IN_CALL
        session.onFocusChange(AudioManager.AUDIOFOCUS_LOSS_TRANSIENT)
        idle(1_700)
        assertEquals(true, events.last().externalCall)

        audioManager.mode = AudioManager.MODE_NORMAL
        idle(1_100)
        assertEquals(false, events.last().externalCall)
    }
}
