package com.fluxer

private const val WIRE_VARINT = 0
private const val WIRE_FIXED64 = 1
private const val WIRE_LENGTH_DELIMITED = 2
private const val WIRE_FIXED32 = 5
private const val MAX_FRAMES = 64
private const val MAX_MESSAGE_LENGTH = 512

internal data class NativeFrame(
    val library: String,
    val functionName: String,
    val functionOffset: Long,
    val relativePc: Long,
)

internal data class NativeTombstone(
    val signalName: String,
    val signalCode: String,
    val faultAddress: Long?,
    val abortMessage: String,
    val cause: String,
    val threadName: String,
    val frames: List<NativeFrame>,
)

private class ProtoReader(
    private val bytes: ByteArray,
    private var position: Int,
    private val end: Int,
) {
    constructor(bytes: ByteArray) : this(bytes, 0, bytes.size)

    fun hasMore(): Boolean = position < end

    fun readVarint(): Long {
        var result = 0L
        var shift = 0
        while (shift < 64) {
            check(position < end)
            val byte = bytes[position++].toInt()
            result = result or ((byte and 0x7F).toLong() shl shift)
            if (byte and 0x80 == 0) {
                return result
            }
            shift += 7
        }
        throw IllegalStateException("Malformed varint")
    }

    fun readString(): String {
        val length = readLength()
        val value = String(bytes, position, length, Charsets.UTF_8)
        position += length
        return value
    }

    fun readMessage(): ProtoReader {
        val length = readLength()
        val message = ProtoReader(bytes, position, position + length)
        position += length
        return message
    }

    fun skip(wireType: Int) {
        when (wireType) {
            WIRE_VARINT -> readVarint()
            WIRE_FIXED64 -> advance(8)
            WIRE_LENGTH_DELIMITED -> advance(readLength())
            WIRE_FIXED32 -> advance(4)
            else -> throw IllegalStateException("Unsupported wire type $wireType")
        }
    }

    fun forEachField(onField: (field: Int, wireType: Int) -> Boolean) {
        while (hasMore()) {
            val tag = readVarint().toInt()
            val field = tag ushr 3
            val wireType = tag and 7
            if (!onField(field, wireType)) {
                skip(wireType)
            }
        }
    }

    private fun readLength(): Int {
        val length = readVarint()
        check(length >= 0 && length <= end - position)
        return length.toInt()
    }

    private fun advance(count: Int) {
        check(count <= end - position)
        position += count
    }
}

private class ParsedThread(
    val name: String,
    val frames: List<NativeFrame>,
)

internal fun parseTombstone(bytes: ByteArray): NativeTombstone? {
    var crashingTid = -1L
    var signalName = ""
    var signalCode = ""
    var faultAddress: Long? = null
    var abortMessage = ""
    var cause = ""
    val threads = mutableMapOf<Long, ParsedThread>()
    runCatching {
        val reader = ProtoReader(bytes)
        reader.forEachField { field, wireType ->
            when {
                field == 6 && wireType == WIRE_VARINT -> {
                    crashingTid = reader.readVarint()
                    true
                }
                field == 10 && wireType == WIRE_LENGTH_DELIMITED -> {
                    var hasFaultAddress = false
                    var address = 0L
                    val signal = reader.readMessage()
                    signal.forEachField { signalField, signalWireType ->
                        when {
                            signalField == 2 && signalWireType == WIRE_LENGTH_DELIMITED -> {
                                signalName = signal.readString()
                                true
                            }
                            signalField == 4 && signalWireType == WIRE_LENGTH_DELIMITED -> {
                                signalCode = signal.readString()
                                true
                            }
                            signalField == 8 && signalWireType == WIRE_VARINT -> {
                                hasFaultAddress = signal.readVarint() != 0L
                                true
                            }
                            signalField == 9 && signalWireType == WIRE_VARINT -> {
                                address = signal.readVarint()
                                true
                            }
                            else -> false
                        }
                    }
                    faultAddress = if (hasFaultAddress) address else null
                    true
                }
                field == 14 && wireType == WIRE_LENGTH_DELIMITED -> {
                    abortMessage = reader.readString()
                    true
                }
                field == 15 && wireType == WIRE_LENGTH_DELIMITED -> {
                    val causeMessage = reader.readMessage()
                    causeMessage.forEachField { causeField, causeWireType ->
                        if (causeField == 1 && causeWireType == WIRE_LENGTH_DELIMITED) {
                            val text = causeMessage.readString()
                            if (cause.isEmpty()) {
                                cause = text
                            }
                            true
                        } else {
                            false
                        }
                    }
                    true
                }
                field == 16 && wireType == WIRE_LENGTH_DELIMITED -> {
                    parseThreadEntry(reader.readMessage())?.let { (id, thread) -> threads[id] = thread }
                    true
                }
                else -> false
            }
        }
    }
    val crashingThread = threads[crashingTid]
    if (signalName.isEmpty() && abortMessage.isEmpty() && crashingThread == null) {
        return null
    }
    return NativeTombstone(
        signalName = signalName,
        signalCode = signalCode,
        faultAddress = faultAddress,
        abortMessage = abortMessage,
        cause = cause,
        threadName = crashingThread?.name ?: "",
        frames = crashingThread?.frames ?: emptyList(),
    )
}

private fun parseThreadEntry(entry: ProtoReader): Pair<Long, ParsedThread>? {
    var key = -1L
    var thread: ParsedThread? = null
    entry.forEachField { field, wireType ->
        when {
            field == 1 && wireType == WIRE_VARINT -> {
                key = entry.readVarint()
                true
            }
            field == 2 && wireType == WIRE_LENGTH_DELIMITED -> {
                thread = parseThread(entry.readMessage())
                true
            }
            else -> false
        }
    }
    val parsed = thread ?: return null
    return key to parsed
}

private fun parseThread(message: ProtoReader): ParsedThread {
    var name = ""
    val frames = mutableListOf<NativeFrame>()
    message.forEachField { field, wireType ->
        when {
            field == 2 && wireType == WIRE_LENGTH_DELIMITED -> {
                name = message.readString()
                true
            }
            field == 4 && wireType == WIRE_LENGTH_DELIMITED -> {
                val frame = parseFrame(message.readMessage())
                if (frames.size < MAX_FRAMES) {
                    frames.add(frame)
                }
                true
            }
            else -> false
        }
    }
    return ParsedThread(name, frames)
}

private fun parseFrame(message: ProtoReader): NativeFrame {
    var relativePc = 0L
    var functionName = ""
    var functionOffset = 0L
    var library = ""
    message.forEachField { field, wireType ->
        when {
            field == 1 && wireType == WIRE_VARINT -> {
                relativePc = message.readVarint()
                true
            }
            field == 4 && wireType == WIRE_LENGTH_DELIMITED -> {
                functionName = message.readString()
                true
            }
            field == 5 && wireType == WIRE_VARINT -> {
                functionOffset = message.readVarint()
                true
            }
            field == 6 && wireType == WIRE_LENGTH_DELIMITED -> {
                library = message.readString()
                true
            }
            else -> false
        }
    }
    return NativeFrame(library, functionName, functionOffset, relativePc)
}

internal fun nativeSignalName(signal: Int): String =
    when (signal) {
        4 -> "SIGILL"
        5 -> "SIGTRAP"
        6 -> "SIGABRT"
        7 -> "SIGBUS"
        8 -> "SIGFPE"
        11 -> "SIGSEGV"
        31 -> "SIGSYS"
        else -> "signal $signal"
    }

internal fun nativeCrashMessage(
    tombstone: NativeTombstone?,
    status: Int,
    description: String?,
): String {
    val signal = tombstone?.signalName?.takeIf { it.isNotEmpty() } ?: nativeSignalName(status)
    val parts = mutableListOf<String>()
    val code = tombstone?.signalCode?.takeIf { it.isNotEmpty() }
    parts.add(if (code != null) "$signal ($code)" else signal)
    tombstone?.faultAddress?.let { parts.add("fault addr ${hex(it)}") }
    tombstone?.frames?.firstOrNull()?.let { parts.add("in ${nativeLibraryName(it.library)}") }
    tombstone?.cause?.takeIf { it.isNotEmpty() }?.let { parts.add(it) }
    tombstone?.abortMessage?.trim()?.takeIf { it.isNotEmpty() }?.let { parts.add("abort: $it") }
    if (tombstone == null) {
        description?.trim()?.takeIf { it.isNotEmpty() }?.let { parts.add(it) }
    }
    return scrubForMeasure(parts.joinToString(", ")).take(MAX_MESSAGE_LENGTH)
}

internal fun nativeCrashStackTrace(tombstone: NativeTombstone?): Array<StackTraceElement> {
    val frames = tombstone?.frames.orEmpty()
    if (frames.isEmpty()) {
        return arrayOf(StackTraceElement("native", "unknown", null, -1))
    }
    return frames
        .map { frame ->
            val method =
                if (frame.functionName.isEmpty()) {
                    "unknown"
                } else {
                    "${frame.functionName}+${hex(frame.functionOffset)}"
                }
            StackTraceElement(nativeLibraryName(frame.library), method, "pc ${hex(frame.relativePc)}", -1)
        }.toTypedArray()
}

private fun nativeLibraryName(path: String): String =
    path.substringAfterLast('/').substringAfterLast('!').ifEmpty { "unknown" }

private fun hex(value: Long): String = "0x${java.lang.Long.toHexString(value)}"
