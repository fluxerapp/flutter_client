package com.fluxer.handoff

import android.content.Intent
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class HandoffLinkTest {
    @Test
    fun joinsPathOntoInstanceWebAppBase() {
        assertEquals(
            "https://web.fluxer.app/channels/111/222",
            HandoffLink.webUrl("/channels/111/222", "https://web.fluxer.app/"),
        )
        assertEquals(
            "https://chat.example.test:8443/app/channels/@me/111",
            HandoffLink.webUrl("/channels/@me/111", " https://chat.example.test:8443/app?x=1 "),
        )
        assertEquals(
            "http://localhost:8080/you",
            HandoffLink.webUrl("/you", "http://localhost:8080"),
        )
    }

    @Test
    fun rejectsUnusablePaths() {
        val base = "https://web.fluxer.app"
        assertNull(HandoffLink.webUrl(null, base))
        assertNull(HandoffLink.webUrl("", base))
        assertNull(HandoffLink.webUrl("channels/111", base))
        assertNull(HandoffLink.webUrl("//evil.example/channels", base))
        assertNull(HandoffLink.webUrl("/channels/ 111", base))
        assertNull(HandoffLink.webUrl("/" + "a".repeat(2048), base))
    }

    @Test
    fun rejectsUnusableBases() {
        val path = "/channels/@me"
        assertNull(HandoffLink.webUrl(path, null))
        assertNull(HandoffLink.webUrl(path, " "))
        assertNull(HandoffLink.webUrl(path, "web.fluxer.app"))
        assertNull(HandoffLink.webUrl(path, "fluxer://channels"))
        assertNull(HandoffLink.webUrl(path, "javascript:alert(1)"))
        assertNull(HandoffLink.webUrl(path, "https:///app"))
        assertNull(HandoffLink.webUrl(path, "https://user:pass@web.fluxer.app"))
    }

    @Test
    fun adoptsFreshLaunchesWithoutDataOrShareActions() {
        val path = "/channels/@me"
        val base = "https://web.fluxer.app"
        val url = "https://web.fluxer.app/channels/@me"
        val newTask = Intent.FLAG_ACTIVITY_NEW_TASK
        assertEquals(url, HandoffLink.adoptableUrl(false, null, newTask, path, base))
        assertEquals(url, HandoffLink.adoptableUrl(false, Intent.ACTION_MAIN, 0, path, base))
        assertNull(HandoffLink.adoptableUrl(true, null, newTask, path, base))
        assertNull(HandoffLink.adoptableUrl(false, Intent.ACTION_SEND, newTask, path, base))
        assertNull(HandoffLink.adoptableUrl(false, Intent.ACTION_SEND_MULTIPLE, newTask, path, base))
        assertNull(HandoffLink.adoptableUrl(false, null, newTask, null, base))
    }

    @Test
    fun ignoresRelaunchesFromRecents() {
        assertNull(
            HandoffLink.adoptableUrl(
                false,
                null,
                Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY,
                "/channels/@me",
                "https://web.fluxer.app",
            ),
        )
    }
}
