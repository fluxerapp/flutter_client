#if os(iOS)
  import AVFoundation
  import Darwin
  import Foundation

  final class BroadcastAudio: SharedAudio {
    private static let socketName = "fluxer_audio"
    private static let chunkBytes = 16_384
    private static let headerBytes =
      MemoryLayout<UInt32>.size + MemoryLayout<AudioStreamBasicDescription>.size
    private static let packetBytesMax = 1 << 20
    private static let queue = DispatchQueue(label: "com.fluxer.voice.broadcast-audio")

    private let converter: SharedAudioConverter
    private let path: String
    private var listener: DispatchSourceRead?
    private var client: DispatchSourceRead?
    private var pending = Data()

    init?(output: @escaping (UnsafePointer<Float>, Int) -> Void) {
      guard
        let group = Bundle.main.object(forInfoDictionaryKey: "RTCAppGroupIdentifier") as? String,
        let container = FileManager.default.containerURL(
          forSecurityApplicationGroupIdentifier: group)
      else {
        return nil
      }
      path = container.appendingPathComponent(Self.socketName).path
      converter = SharedAudioConverter(output: output)
    }

    func start() {
      Self.queue.async { [self] in
        listen()
      }
    }

    func stop() {
      Self.queue.async { [self] in
        client?.cancel()
        client = nil
        listener?.cancel()
        listener = nil
        pending.removeAll()
        unlink(path)
      }
    }

    private func listen() {
      unlink(path)
      let descriptor = socket(AF_UNIX, SOCK_STREAM, 0)
      guard descriptor >= 0 else {
        return
      }
      var address = sockaddr_un()
      address.sun_family = sa_family_t(AF_UNIX)
      let capacity = MemoryLayout.size(ofValue: address.sun_path)
      guard path.utf8.count < capacity else {
        close(descriptor)
        return
      }
      withUnsafeMutableBytes(of: &address.sun_path) { bytes in
        bytes.copyBytes(from: path.utf8)
      }
      let bound = withUnsafePointer(to: &address) { pointer in
        pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) {
          bind(descriptor, $0, socklen_t(MemoryLayout<sockaddr_un>.size))
        }
      }
      guard bound == 0, Darwin.listen(descriptor, 1) == 0 else {
        close(descriptor)
        return
      }
      let source = DispatchSource.makeReadSource(fileDescriptor: descriptor, queue: Self.queue)
      source.setEventHandler { [weak self] in
        self?.accept(from: descriptor)
      }
      source.setCancelHandler {
        close(descriptor)
      }
      listener = source
      source.resume()
    }

    private func accept(from descriptor: Int32) {
      let connection = Darwin.accept(descriptor, nil, nil)
      guard connection >= 0 else {
        return
      }
      _ = fcntl(connection, F_SETFL, fcntl(connection, F_GETFL) | O_NONBLOCK)
      client?.cancel()
      pending.removeAll()
      let source = DispatchSource.makeReadSource(fileDescriptor: connection, queue: Self.queue)
      source.setEventHandler { [weak self] in
        self?.read(from: connection)
      }
      source.setCancelHandler {
        close(connection)
      }
      client = source
      source.resume()
    }

    private func read(from connection: Int32) {
      var chunk = [UInt8](repeating: 0, count: Self.chunkBytes)
      let count = Darwin.read(connection, &chunk, chunk.count)
      guard count > 0 else {
        if count == 0 || errno != EAGAIN {
          disconnect()
        }
        return
      }
      pending.append(contentsOf: chunk[0..<count])
      while pending.count >= Self.headerBytes {
        let (length, description) = header()
        guard length <= Self.packetBytesMax else {
          disconnect()
          return
        }
        guard pending.count >= Self.headerBytes + length else {
          return
        }
        play(pending.dropFirst(Self.headerBytes).prefix(length), as: description)
        pending = Data(pending.dropFirst(Self.headerBytes + length))
      }
    }

    private func header() -> (length: Int, description: AudioStreamBasicDescription) {
      pending.withUnsafeBytes { bytes in
        (
          Int(bytes.loadUnaligned(as: UInt32.self)),
          bytes.loadUnaligned(
            fromByteOffset: MemoryLayout<UInt32>.size, as: AudioStreamBasicDescription.self)
        )
      }
    }

    private func play(_ samples: Data, as description: AudioStreamBasicDescription) {
      var description = description
      let frameBytes = Int(description.mBytesPerFrame)
      guard frameBytes > 0, let format = AVAudioFormat(streamDescription: &description),
        let buffer = AVAudioPCMBuffer(
          pcmFormat: format, frameCapacity: AVAudioFrameCount(samples.count / frameBytes)),
        let destination = buffer.mutableAudioBufferList.pointee.mBuffers.mData
      else {
        return
      }
      buffer.frameLength = buffer.frameCapacity
      samples.copyBytes(
        to: destination.assumingMemoryBound(to: UInt8.self),
        count: Int(buffer.frameLength) * frameBytes)
      converter.convert(buffer)
    }

    private func disconnect() {
      client?.cancel()
      client = nil
      pending.removeAll()
    }
  }
#endif
