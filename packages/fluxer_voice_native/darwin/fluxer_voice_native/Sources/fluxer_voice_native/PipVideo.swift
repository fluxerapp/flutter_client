#if os(iOS)
  import CoreVideo
  import fluxer_voice

  final class PipVideo: PipVideoSource, VideoOutput {
    private let open: (VideoOutput) -> Bool
    private let close: (VideoOutput) -> Void
    private let lock = NSLock()
    private var sink: PipFrameSink?

    init(open: @escaping (VideoOutput) -> Bool, close: @escaping (VideoOutput) -> Void) {
      self.open = open
      self.close = close
    }

    func attach(_ sink: PipFrameSink) -> Bool {
      replaceSink(sink)
      guard open(self) else {
        replaceSink(nil)
        return false
      }
      return true
    }

    func detach() {
      close(self)
      replaceSink(nil)
    }

    func show(_ image: CVPixelBuffer) {
      lock.lock()
      let sink = sink
      lock.unlock()
      sink?.enqueue(pixelBuffer: image, rotation: .none)
    }

    private func replaceSink(_ next: PipFrameSink?) {
      lock.lock()
      sink = next
      lock.unlock()
    }
  }

  extension VideoStream.Key {
    init?(pipId: String?) {
      guard let parts = pipId?.split(separator: ":", maxSplits: 1), parts.count == 2,
        let connection = Int64(parts[0])
      else {
        return nil
      }
      self.init(connection: connection, sessionId: String(parts[1]))
    }
  }
#endif
