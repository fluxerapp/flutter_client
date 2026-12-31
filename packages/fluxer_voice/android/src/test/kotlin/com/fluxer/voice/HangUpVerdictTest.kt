package com.fluxer.voice

import android.telecom.DisconnectCause
import org.junit.Assert.assertEquals
import org.junit.Test

class HangUpVerdictTest {
    private val ended = EndedTelecomCall(
        callId = "live",
        cause = DisconnectCause.LOCAL,
        activeForMs = 60_000,
        sinceHeldMs = null,
        wasHolding = false,
    )
    private val calm = HangUpSurroundings(
        externalCall = false,
        sinceExternalCallMs = 60_000,
        sinceRouteChangeMs = 60_000,
        hasHangUpDevice = true,
    )

    @Test
    fun aCalmCallWithAHeadsetWasHungUp() {
        assertEquals(HangUpVerdict.UserHungUp, hangUpVerdict(ended, calm))
    }

    @Test
    fun everyOtherEndKeepsTheVoiceCall() {
        val cases = listOf(
            HangUpVerdict.OtherCause to hangUpVerdict(ended.copy(cause = DisconnectCause.REJECTED), calm),
            HangUpVerdict.OtherCause to hangUpVerdict(ended.copy(cause = null), calm),
            HangUpVerdict.ExternalCall to hangUpVerdict(ended, calm.copy(externalCall = true)),
            HangUpVerdict.ExternalCall to hangUpVerdict(ended, calm.copy(sinceExternalCallMs = 2_000)),
            HangUpVerdict.Held to hangUpVerdict(ended.copy(wasHolding = true), calm),
            HangUpVerdict.Held to hangUpVerdict(ended.copy(sinceHeldMs = 2_000), calm),
            HangUpVerdict.NotActiveLongEnough to hangUpVerdict(ended.copy(activeForMs = 4_000), calm),
            HangUpVerdict.NotActiveLongEnough to hangUpVerdict(ended.copy(activeForMs = null), calm),
            HangUpVerdict.RouteChanging to hangUpVerdict(ended, calm.copy(sinceRouteChangeMs = 1_000)),
            HangUpVerdict.NoHangUpDevice to hangUpVerdict(ended, calm.copy(hasHangUpDevice = false)),
        )
        for ((expected, actual) in cases) {
            assertEquals(expected, actual)
        }
    }
}
