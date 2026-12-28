import Foundation

final class ActiveCapture {
  private let lock = NSLock()
  private var current: Int64
  private var requested: EncoderLimits
  private var control: EncoderControl?
  private var encoder: VideoEncoder?
  private var track: TrackCapture?
  private var audio: SharedAudio?

  init(connection: Int64, requested: EncoderLimits) {
    current = connection
    self.requested = requested
  }

  func start(trackId: String, shareAudio: Bool, library: EngineLibrary) -> Bool {
    let encoder = VideoEncoder(limits: requested) { [weak self, weak library] frame in
      if let self, let library {
        library.push(frame, connection: self.connection)
      }
    }
    guard let track = TrackCapture(trackId: trackId, encoder: encoder) else {
      return false
    }
    self.encoder = encoder
    self.track = track
    if shareAudio {
      audio = Self.sharedAudio { [weak self, weak library] samples, frames in
        if let self, let library {
          library.pushScreenAudio(
            samples, frames: frames, channels: SharedAudioConverter.channels,
            connection: self.connection)
        }
      }
      audio?.start()
    }
    return true
  }

  func stop() {
    track?.stop()
    audio?.stop()
  }

  func move(to connection: Int64) {
    lock.lock()
    defer { lock.unlock() }
    current = connection
    encoder?.requestKeyframe()
  }

  func request(_ limits: EncoderLimits) {
    lock.lock()
    defer { lock.unlock() }
    requested = limits
    if let control {
      encoder?.apply(control, requested: limits)
    }
  }

  func apply(_ next: EncoderControl) {
    lock.lock()
    defer { lock.unlock() }
    control = next
    encoder?.apply(next, requested: requested)
  }

  private var connection: Int64 {
    lock.lock()
    defer { lock.unlock() }
    return current
  }

  private static func sharedAudio(
    output: @escaping (UnsafePointer<Float>, Int) -> Void
  ) -> SharedAudio? {
    #if os(iOS)
      return BroadcastAudio(output: output)
    #else
      if #available(macOS 13.0, *) {
        return SystemAudio(output: output)
      }
      return nil
    #endif
  }
}
