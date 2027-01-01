package com.fluxer.voice

private const val MUTE_RETURN_WINDOW_MS = 3_000L

internal enum class SystemMuteAction { None, Report, ClearAgain }

internal class SystemMuteFilter(private val clock: () -> Long) {
    var isMuted = false
        private set
    private var clearedAt: Long? = null

    fun onCleared() {
        isMuted = false
        clearedAt = clock()
    }

    fun onSettled(systemMuted: Boolean): SystemMuteAction {
        if (systemMuted == isMuted) {
            return SystemMuteAction.None
        }
        val cleared = clearedAt
        if (systemMuted && cleared != null && clock() - cleared < MUTE_RETURN_WINDOW_MS) {
            clearedAt = null
            return SystemMuteAction.ClearAgain
        }
        isMuted = systemMuted
        return SystemMuteAction.Report
    }

    fun reset() {
        isMuted = false
        clearedAt = null
    }
}
