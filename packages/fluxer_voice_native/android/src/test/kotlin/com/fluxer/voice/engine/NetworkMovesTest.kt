package com.fluxer.voice.engine

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class NetworkMovesTest {
    @Test
    fun `the network calls start on is no move`() {
        val moves = NetworkMoves("wifi")
        assertFalse(moves.available("wifi"))
        assertFalse(moves.available("wifi"))
    }

    @Test
    fun `every other network is a move`() {
        val moves = NetworkMoves("wifi")
        assertTrue(moves.available("cellular"))
        assertFalse(moves.available("cellular"))
        assertTrue(moves.available("wifi"))
    }

    @Test
    fun `the first network after starting offline is a move`() {
        val moves = NetworkMoves<String>(null)
        assertTrue(moves.available("wifi"))
        assertFalse(moves.available("wifi"))
    }
}
