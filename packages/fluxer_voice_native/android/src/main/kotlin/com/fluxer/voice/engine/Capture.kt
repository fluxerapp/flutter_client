package com.fluxer.voice.engine

internal const val ENCODER_RETRY_MILLIS = 1_000L

internal interface Capture {
    fun apply(limits: EncoderLimits)

    fun setActive(active: Boolean)

    fun requestKeyframe()

    fun stop()
}
