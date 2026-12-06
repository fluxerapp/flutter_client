package com.fluxer

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test
import java.io.ByteArrayOutputStream

class NativeTombstoneTest {
    private class Proto {
        private val output = ByteArrayOutputStream()

        fun varint(
            field: Int,
            value: Long,
        ): Proto {
            writeRaw((field shl 3).toLong())
            writeRaw(value)
            return this
        }

        fun string(
            field: Int,
            value: String,
        ): Proto = bytes(field, value.toByteArray(Charsets.UTF_8))

        fun message(
            field: Int,
            value: Proto,
        ): Proto = bytes(field, value.build())

        fun build(): ByteArray = output.toByteArray()

        private fun bytes(
            field: Int,
            value: ByteArray,
        ): Proto {
            writeRaw(((field shl 3) or 2).toLong())
            writeRaw(value.size.toLong())
            output.write(value)
            return this
        }

        private fun writeRaw(value: Long) {
            var remaining = value
            while (remaining and 0x7FL.inv() != 0L) {
                output.write(((remaining and 0x7F) or 0x80).toInt())
                remaining = remaining ushr 7
            }
            output.write(remaining.toInt())
        }
    }

    private fun frame(
        relPc: Long,
        function: String,
        offset: Long,
        file: String,
    ): Proto =
        Proto()
            .varint(1, relPc)
            .varint(2, relPc + 0x1000)
            .string(4, function)
            .varint(5, offset)
            .string(6, file)
            .string(8, "abcdef")

    private fun thread(
        id: Long,
        name: String,
        vararg frames: Proto,
    ): Proto {
        val thread = Proto().varint(1, id).string(2, name)
        frames.forEach { thread.message(4, it) }
        return Proto().varint(1, id).message(2, thread)
    }

    @Test
    fun parsesSignalAbortAndCrashingThread() {
        val bytes =
            Proto()
                .varint(1, 1)
                .string(2, "google/fingerprint")
                .varint(5, 4321)
                .varint(6, 4400)
                .message(
                    10,
                    Proto()
                        .varint(1, 11)
                        .string(2, "SIGSEGV")
                        .varint(3, 1)
                        .string(4, "SEGV_MAPERR")
                        .varint(8, 1)
                        .varint(9, 0),
                ).string(14, "")
                .message(15, Proto().string(1, "null pointer dereference"))
                .message(16, thread(4321, "main", frame(0x10, "main", 0, "/system/lib64/libc.so")))
                .message(
                    16,
                    thread(
                        4400,
                        "1.raster",
                        frame(0x1a2b, "", 0, "/data/app/~~x==/com.fluxer.canary-y==/base.apk!libflutter.so"),
                        frame(0x77, "pthread_start", 0x24, "/apex/com.android.runtime/lib64/bionic/libc.so"),
                    ),
                ).message(17, Proto().string(1, "mapping"))
                .build()

        val tombstone = parseTombstone(bytes)!!

        assertEquals("SIGSEGV", tombstone.signalName)
        assertEquals("SEGV_MAPERR", tombstone.signalCode)
        assertEquals(0L, tombstone.faultAddress)
        assertEquals("null pointer dereference", tombstone.cause)
        assertEquals("1.raster", tombstone.threadName)
        assertEquals(2, tombstone.frames.size)
        assertEquals(0x1a2bL, tombstone.frames[0].relativePc)
        assertEquals(
            "SIGSEGV (SEGV_MAPERR), fault addr 0x0, in libflutter.so, null pointer dereference",
            nativeCrashMessage(tombstone, 11, null),
        )

        val stack = nativeCrashStackTrace(tombstone)
        assertEquals("libflutter.so", stack[0].className)
        assertEquals("unknown", stack[0].methodName)
        assertEquals("pc 0x1a2b", stack[0].fileName)
        assertEquals("libc.so", stack[1].className)
        assertEquals("pthread_start+0x24", stack[1].methodName)
    }

    @Test
    fun scrubsAbortMessage() {
        val bytes =
            Proto()
                .varint(6, 1)
                .message(10, Proto().string(2, "SIGABRT"))
                .string(14, "Check failed: connect to chat.example.org for 1558635549802102784")
                .build()

        val tombstone = parseTombstone(bytes)!!

        assertNull(tombstone.faultAddress)
        assertEquals(
            "SIGABRT, abort: Check failed: connect to instance for :id",
            nativeCrashMessage(tombstone, 6, null),
        )
        assertEquals("native", nativeCrashStackTrace(tombstone)[0].className)
    }

    @Test
    fun keepsFieldsParsedBeforeTruncation() {
        val full =
            Proto()
                .varint(6, 7)
                .message(10, Proto().string(2, "SIGBUS"))
                .message(16, thread(7, "worker", frame(0x40, "fn", 4, "/lib/libx.so")))
                .message(18, Proto().string(1, "x".repeat(200)))
                .build()

        val tombstone = parseTombstone(full.copyOf(full.size - 50))!!

        assertEquals("SIGBUS", tombstone.signalName)
        assertEquals("worker", tombstone.threadName)
        assertEquals(1, tombstone.frames.size)
    }

    @Test
    fun fallsBackToExitStatusWithoutTombstone() {
        assertNull(parseTombstone(ByteArray(0)))
        assertNull(parseTombstone(byteArrayOf(0x7f, 0x7f)))
        assertEquals("SIGSEGV, crash", nativeCrashMessage(null, 11, "crash"))
        assertEquals("signal 42", nativeCrashMessage(null, 42, null))
    }
}
