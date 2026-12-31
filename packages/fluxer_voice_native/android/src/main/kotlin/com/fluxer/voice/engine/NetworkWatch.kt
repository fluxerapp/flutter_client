package com.fluxer.voice.engine

import android.content.Context
import android.net.ConnectivityManager
import android.net.Network

internal class NetworkWatch(
    context: Context,
    private val moved: () -> Unit,
) {
    init {
        runCatching {
            val connectivity = context.getSystemService(ConnectivityManager::class.java)
            val moves = NetworkMoves(connectivity.activeNetwork)
            connectivity.registerDefaultNetworkCallback(
                object : ConnectivityManager.NetworkCallback() {
                    override fun onAvailable(network: Network) {
                        if (moves.available(network)) {
                            moved()
                        }
                    }
                },
            )
        }
    }
}
