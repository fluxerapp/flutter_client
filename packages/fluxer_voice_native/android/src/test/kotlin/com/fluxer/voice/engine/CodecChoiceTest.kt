package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Test

class CodecChoiceTest {
    private var now = 10_000L
    private val choice = CodecChoice { now }

    private fun among(vararg names: String) = choice.among(names.toList()) { it }

    @Test
    fun `busy hardware returns after a rest`() {
        choice.markBusy("hardware")
        assertEquals(listOf("software"), among("hardware", "software"))
        now += CodecChoice.REST_MILLIS
        assertEquals(listOf("hardware", "software"), among("hardware", "software"))
    }

    @Test
    fun `hardware that stays busy rests longer until it worked again`() {
        choice.markBusy("hardware")
        now += CodecChoice.REST_MILLIS
        choice.markBusy("hardware")
        now += CodecChoice.REST_MILLIS
        assertEquals(listOf("software"), among("hardware", "software"))
        now += CodecChoice.LONG_REST_MILLIS
        choice.markBusy("hardware", worked = true)
        now += CodecChoice.REST_MILLIS
        assertEquals(listOf("hardware", "software"), among("hardware", "software"))
    }

    @Test
    fun `a busy codec without another choice is tried anyway`() {
        choice.markBusy("hardware")
        assertEquals(listOf("hardware"), among("hardware"))
        choice.markBroken("software")
        assertEquals(listOf("hardware"), among("hardware", "software"))
    }

    @Test
    fun `a broken codec stays out until it is forgiven`() {
        choice.markBroken("hardware")
        now += CodecChoice.LONG_REST_MILLIS
        assertEquals(listOf("software"), among("hardware", "software"))
        choice.forgiveBroken()
        assertEquals(listOf("hardware", "software"), among("hardware", "software"))
    }
}
