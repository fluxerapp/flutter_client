package com.fluxer.voice.pip

import android.graphics.Rect
import com.fluxer.voice.NativePipAction
import com.fluxer.voice.NativePipConfig
import kotlin.math.roundToInt

internal data class VoicePipSpec(
    val aspectWidth: Int,
    val aspectHeight: Int,
    val sourceRect: Rect?,
    val actions: List<NativePipAction> = emptyList(),
)

internal object VoicePipParams {
    private const val MAX_RATIO_NUMERATOR = 238
    private const val RATIO_DENOMINATOR = 100

    fun clampAspect(width: Long, height: Long): Pair<Int, Int> {
        if (width <= 0 || height <= 0) {
            return 16 to 9
        }
        val ratio = width.toDouble() / height.toDouble()
        val max = MAX_RATIO_NUMERATOR.toDouble() / RATIO_DENOMINATOR
        return when {
            ratio > max -> MAX_RATIO_NUMERATOR to RATIO_DENOMINATOR
            ratio < 1 / max -> RATIO_DENOMINATOR to MAX_RATIO_NUMERATOR
            else -> (ratio * 1000).roundToInt().coerceAtLeast(1) to 1000
        }
    }

    fun spec(
        config: NativePipConfig?,
        density: Float,
        maxActions: Int = Int.MAX_VALUE,
    ): VoicePipSpec? {
        config ?: return null
        val (aspectWidth, aspectHeight) = clampAspect(config.aspectWidth, config.aspectHeight)
        val rect = config.sourceRect?.let {
            val left = (it.left * density).roundToInt()
            val top = (it.top * density).roundToInt()
            val right = ((it.left + it.width) * density).roundToInt()
            val bottom = ((it.top + it.height) * density).roundToInt()
            if (right > left && bottom > top) Rect(left, top, right, bottom) else null
        }?.let { fitToAspect(it, aspectWidth, aspectHeight) }
        val actions = config.actions.orEmpty().take(maxActions)
        return VoicePipSpec(aspectWidth, aspectHeight, rect, actions)
    }

    fun fitToAspect(rect: Rect, aspectWidth: Int, aspectHeight: Int): Rect? {
        val width = rect.width()
        val height = rect.height()
        if (width <= 0 || height <= 0 || aspectWidth <= 0 || aspectHeight <= 0) {
            return null
        }
        val target = aspectWidth.toDouble() / aspectHeight.toDouble()
        val fittedWidth: Int
        val fittedHeight: Int
        if (width.toDouble() / height.toDouble() > target) {
            fittedWidth = (height * target).roundToInt().coerceAtMost(width)
            fittedHeight = height
        } else {
            fittedWidth = width
            fittedHeight = (width / target).roundToInt().coerceAtMost(height)
        }
        if (fittedWidth <= 0 || fittedHeight <= 0) {
            return null
        }
        val left = rect.left + (width - fittedWidth) / 2
        val top = rect.top + (height - fittedHeight) / 2
        return Rect(left, top, left + fittedWidth, top + fittedHeight)
    }
}
