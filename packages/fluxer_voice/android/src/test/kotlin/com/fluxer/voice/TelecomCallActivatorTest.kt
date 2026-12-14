package com.fluxer.voice

import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.telecom.Connection
import com.hiennv.flutter_callkit_incoming.CallkitConnection
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowLooper
import java.util.concurrent.TimeUnit

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [Build.VERSION_CODES.S])
class TelecomCallActivatorTest {
    private val context = RuntimeEnvironment.getApplication()
    private val activator = TelecomCallActivator(Handler(Looper.getMainLooper()))
    private var result: NativeTelecomCallStatus? = null

    @After
    fun tearDown() {
        CallkitConnection.clearAll()
    }

    private fun ensure(id: String) {
        activator.ensureActive(id) { result = it }
    }

    private fun idle(ms: Long) {
        ShadowLooper.idleMainLooper(ms, TimeUnit.MILLISECONDS)
    }

    @Test
    fun dialingCallIsMadeActive() {
        val connection = CallkitConnection(context, "voice", Bundle()).apply { setDialing() }

        ensure("voice")

        assertEquals(NativeTelecomCallStatus.ACTIVE, result)
        assertEquals(Connection.STATE_ACTIVE, connection.state)
    }

    @Test
    fun connectionThatAppearsLateIsStillActivated() {
        ensure("voice")
        idle(500)
        assertNull(result)

        val connection = CallkitConnection(context, "voice", Bundle()).apply { setDialing() }
        idle(200)

        assertEquals(NativeTelecomCallStatus.ACTIVE, result)
        assertEquals(Connection.STATE_ACTIVE, connection.state)
    }

    @Test
    fun missingConnectionTimesOut() {
        ensure("voice")

        idle(3_200)

        assertEquals(NativeTelecomCallStatus.MISSING, result)
    }

    @Test
    fun heldCallIsLeftOnHold() {
        val connection = CallkitConnection(context, "voice", Bundle()).apply { setOnHold() }

        ensure("voice")

        assertEquals(NativeTelecomCallStatus.ACTIVE, result)
        assertEquals(Connection.STATE_HOLDING, connection.state)
    }
}
