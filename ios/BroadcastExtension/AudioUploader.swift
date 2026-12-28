import CoreMedia
import Darwin
import Foundation

final class AudioUploader {
    private static let retryInterval: TimeInterval = 1
    private static let sendBufferBytes: Int32 = 262_144
    private static let sendTimeoutMicros: Int32 = 200_000
    private static let packetsQueuedMax = 16

    private let path: String
    private let queue = DispatchQueue(label: "com.fluxer.broadcast.audioUploader")
    private let slots = DispatchSemaphore(value: packetsQueuedMax)
    private var descriptor: Int32 = -1
    private let lock = NSLock()
    private var connected = false
    private var nextAttempt = Date.distantPast

    init(path: String) {
        self.path = path
    }

    func send(sample: CMSampleBuffer) {
        guard hasListener(), slots.wait(timeout: .now()) == .success else {
            return
        }
        guard let packet = Self.packet(from: sample) else {
            slots.signal()
            return
        }
        queue.async { [self] in
            defer { slots.signal() }
            guard connect() else {
                return
            }
            write(packet)
        }
    }

    private func hasListener() -> Bool {
        lock.lock()
        defer { lock.unlock() }
        return connected || Date() >= nextAttempt
    }

    private func setConnected(_ value: Bool) {
        lock.lock()
        connected = value
        nextAttempt = value ? .distantPast : Date().addingTimeInterval(Self.retryInterval)
        lock.unlock()
    }

    func close() {
        queue.async { [self] in
            disconnect()
        }
    }

    private static func packet(from sample: CMSampleBuffer) -> Data? {
        guard let format = CMSampleBufferGetFormatDescription(sample),
              let description = CMAudioFormatDescriptionGetStreamBasicDescription(format),
              let block = CMSampleBufferGetDataBuffer(sample) else {
            return nil
        }
        let length = CMBlockBufferGetDataLength(block)
        var packet = Data()
        withUnsafeBytes(of: UInt32(length)) { packet.append(contentsOf: $0) }
        withUnsafeBytes(of: description.pointee) { packet.append(contentsOf: $0) }
        let header = packet.count
        packet.count += length
        let copied = packet.withUnsafeMutableBytes { bytes in
            bytes.baseAddress.map {
                CMBlockBufferCopyDataBytes(
                    block,
                    atOffset: 0,
                    dataLength: length,
                    destination: $0 + header
                )
            }
        }
        return copied == noErr ? packet : nil
    }

    private func connect() -> Bool {
        if descriptor >= 0 {
            return true
        }
        setConnected(false)
        let candidate = socket(AF_UNIX, SOCK_STREAM, 0)
        guard candidate >= 0 else {
            return false
        }
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        guard path.utf8.count < MemoryLayout.size(ofValue: address.sun_path) else {
            Darwin.close(candidate)
            return false
        }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: path.utf8) }
        let connected = withUnsafePointer(to: &address) { pointer in
            pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(candidate, $0, socklen_t(MemoryLayout<sockaddr_un>.size))
            }
        }
        guard connected == 0 else {
            Darwin.close(candidate)
            return false
        }
        var enabled: Int32 = 1
        var bufferBytes = Self.sendBufferBytes
        let size = socklen_t(MemoryLayout<Int32>.size)
        setsockopt(candidate, SOL_SOCKET, SO_NOSIGPIPE, &enabled, size)
        setsockopt(candidate, SOL_SOCKET, SO_SNDBUF, &bufferBytes, size)
        var patience = timeval(tv_sec: 0, tv_usec: Self.sendTimeoutMicros)
        setsockopt(
            candidate,
            SOL_SOCKET,
            SO_SNDTIMEO,
            &patience,
            socklen_t(MemoryLayout<timeval>.size)
        )
        descriptor = candidate
        setConnected(true)
        return true
    }

    private func write(_ packet: Data) {
        packet.withUnsafeBytes { bytes in
            var offset = 0
            while offset < bytes.count {
                let written = Darwin.write(
                    descriptor,
                    bytes.baseAddress.map { $0 + offset },
                    bytes.count - offset
                )
                guard written > 0 else {
                    disconnect()
                    return
                }
                offset += written
            }
        }
    }

    private func disconnect() {
        if descriptor >= 0 {
            Darwin.close(descriptor)
            descriptor = -1
            setConnected(false)
        }
    }
}
