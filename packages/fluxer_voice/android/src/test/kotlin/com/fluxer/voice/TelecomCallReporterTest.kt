package com.fluxer.voice

import android.app.Application
import android.os.Build
import android.os.Bundle
import com.hiennv.flutter_callkit_incoming.CallkitConnection
import com.hiennv.flutter_callkit_incoming.CallkitConstants
import com.hiennv.flutter_callkit_incoming.Data
import com.hiennv.flutter_callkit_incoming.addCall
import com.hiennv.flutter_callkit_incoming.removeAllCalls
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowLooper

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [Build.VERSION_CODES.S])
class TelecomCallReporterTest {
    private val context: Application = RuntimeEnvironment.getApplication()
    private val events = mutableListOf<Pair<String, Map<String, Any?>>>()
    private val reporter = TelecomCallReporter(context, sendEvent = { event, body -> events.add(event to body) })
    private val endedAction = "${context.packageName}.${CallkitConstants.ACTION_CALL_ENDED}"

    @After
    fun tearDown() {
        removeAllCalls(context)
        CallkitConnection.clearAll()
    }

    private fun endedIds(): List<String?> {
        ShadowLooper.idleMainLooper()
        return shadowOf(context).broadcastIntents.filter { it.action == endedAction }.map {
            it.getBundleExtra(CallkitConstants.EXTRA_CALLKIT_INCOMING_DATA)
                ?.getString(CallkitConstants.EXTRA_CALLKIT_ID)
        }
    }

    @Test
    fun anAcceptedCallIsEndedThroughThePlugin() {
        addCall(context, Data(mapOf("id" to "live")), true)

        reporter.hungUp("live")

        assertEquals(listOf("live"), endedIds())
    }

    @Test
    fun ringingEndedAndReplacedCallsAreLeftAlone() {
        addCall(context, Data(mapOf("id" to "ringing")), false)
        addCall(context, Data(mapOf("id" to "replaced")), true)
        CallkitConnection(context, "replaced", Bundle())

        reporter.hungUp("ringing")
        reporter.hungUp("replaced")
        reporter.hungUp("gone")

        assertEquals(emptyList<String?>(), endedIds())
    }

    @Test
    fun aDroppedHoldIsResumedUnlessTheCallCameBack() {
        CallkitConnection(context, "back", Bundle())

        reporter.holdOver("gone")
        reporter.holdOver("back")
        ShadowLooper.idleMainLooper()

        assertEquals(
            listOf(CallkitConstants.ACTION_CALL_TOGGLE_HOLD to mapOf<String, Any?>("id" to "gone", "isOnHold" to false)),
            events,
        )
    }
}
