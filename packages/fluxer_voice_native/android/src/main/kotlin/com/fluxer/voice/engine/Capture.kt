package com.fluxer.voice.engine

internal interface Capture {
    fun apply(control: LayerControl)

    fun request(limits: EncoderLimits)

    fun requestKeyframe()

    fun stop()
}
