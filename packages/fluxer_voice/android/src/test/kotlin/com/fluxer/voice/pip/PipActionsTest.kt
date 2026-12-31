package com.fluxer.voice.pip

import android.os.Build
import android.os.Looper
import com.fluxer.voice.NativePipAction
import com.fluxer.voice.NativePipActionKind
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [Build.VERSION_CODES.O, Build.VERSION_CODES.S, Build.VERSION_CODES.UPSIDE_DOWN_CAKE])
class PipActionsTest {
    private val pressed = mutableListOf<NativePipActionKind>()
    private val context = RuntimeEnvironment.getApplication()
    private val actions = PipActions(context) { pressed.add(it) }
    private val shown = NativePipActionKind.entries.map { NativePipAction(it, it.name) }

    @Before
    fun allowPrivateReceivers() {
        shadowOf(context).grantPermissions(
            "${context.packageName}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION",
        )
    }

    private fun pressAll() {
        actions.build(shown).forEach { it.actionIntent.send() }
        shadowOf(Looper.getMainLooper()).idle()
    }

    @Test
    fun everyButtonReportsItsOwnAction() {
        actions.listen(true)
        pressAll()
        assertEquals(NativePipActionKind.entries, pressed)
    }

    @Test
    fun buttonsAreIgnoredOnceDisarmed() {
        actions.listen(true)
        actions.listen(true)
        actions.listen(false)
        pressAll()
        assertTrue(pressed.isEmpty())
    }

    @Test
    fun buttonsCarryTheirLabelForScreenReaders() {
        val built = actions.build(shown)
        assertEquals(shown.map { it.label }, built.map { it.contentDescription })
        assertTrue(built.all { it.actionIntent.creatorPackage == context.packageName })
    }
}
