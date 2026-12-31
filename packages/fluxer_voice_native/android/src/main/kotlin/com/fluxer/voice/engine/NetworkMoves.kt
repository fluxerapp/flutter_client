package com.fluxer.voice.engine

internal class NetworkMoves<T : Any>(
    private var current: T?,
) {
    @Synchronized
    fun available(network: T): Boolean {
        val moved = network != current
        current = network
        return moved
    }
}
