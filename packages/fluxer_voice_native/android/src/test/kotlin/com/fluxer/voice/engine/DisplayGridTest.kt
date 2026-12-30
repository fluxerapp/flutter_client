package com.fluxer.voice.engine

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class DisplayGridTest {
    @Test
    fun `a single view shows its pictures at once`() {
        val grid = DisplayGrid()
        grid.enter()
        assertEquals(0L, grid.delayAt(1_003))
    }

    @Test
    fun `several views show their pictures together at most sixty times a second`() {
        val grid = DisplayGrid()
        repeat(4) { grid.enter() }
        val shown =
            (0 until 4)
                .flatMap { view -> (0 until 30).map { 1_000L + it * 1_000 / 30 + view * 8 } }
                .map { it + grid.delayAt(it) }
        assertTrue(shown.distinct().size <= 61)
        assertTrue((1_000L..1_200L).all { grid.delayAt(it) in 0..17 })
        repeat(3) { grid.leave() }
        assertEquals(0L, grid.delayAt(1_003))
    }
}
