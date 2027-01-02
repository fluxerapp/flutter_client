import Foundation

#if os(iOS) && canImport(ScreenCaptureKit)
  import ScreenCaptureKit
#endif

final class ActiveCapture {
  private let lock = NSLock()
  private let screen: Bool
  private weak var library: EngineLibrary?
  private var current: Int64
  private var requested: EncoderLimits
  private var controls: [UInt8: LayerControl] = [:]
  private var encoders: [UInt8: VideoEncoder] = [:]
  private var latest: CapturedImage?
  private var stopped = false
  private var source: CaptureSource?
  private var audio: SharedAudio?

  init(connection: Int64, requested: EncoderLimits, screen: Bool, library: EngineLibrary) {
    current = connection
    self.requested = requested
    self.screen = screen
    self.library = library
  }

  func start(trackId: String, shareAudio: Bool) -> Bool {
    guard
      let track = TrackCapture(
        trackId: trackId,
        output: { [weak self] image in
          self?.encode(image)
        })
    else {
      return false
    }
    source = track
    if shareAudio {
      audio = Self.sharedAudio { [weak self] samples, frames in
        self?.push(samples, frames: frames)
      }
      audio?.start()
    }
    return true
  }

  #if os(iOS) && canImport(ScreenCaptureKit)
    @available(iOS 27.0, *)
    func start(
      screen filter: SCContentFilter, shareAudio: Bool, ended: @escaping (Int64) -> Void
    ) throws {
      let screen = DeviceScreen(
        filter: filter, shareAudio: shareAudio,
        output: { [weak self] image in
          self?.encode(image)
        },
        audio: { [weak self] samples, frames in
          self?.push(samples, frames: frames)
        },
        ended: { [weak self] in
          if let self {
            ended(connection)
          }
        })
      source = screen
      try screen.start()
    }
  #endif

  var picture: CapturedImage? {
    lock.lock()
    defer { lock.unlock() }
    return latest
  }

  func stop() {
    source?.stop()
    audio?.stop()
    lock.lock()
    defer { lock.unlock() }
    stopped = true
    encoders.removeAll()
    latest = nil
  }

  func move(to connection: Int64) {
    lock.lock()
    defer { lock.unlock() }
    current = connection
    encoders.values.forEach { $0.requestKeyframe() }
  }

  func request(_ limits: EncoderLimits) {
    lock.lock()
    defer { lock.unlock() }
    requested = limits
    for (layer, encoder) in encoders {
      if let control = controls[layer] {
        encoder.apply(control, requested: limits)
      }
    }
  }

  func apply(_ next: LayerControl) {
    lock.lock()
    defer { lock.unlock() }
    guard !stopped else {
      return
    }
    controls[next.layer] = next
    if let encoder = encoders[next.layer] {
      encoder.apply(next, requested: requested)
    } else if next.active {
      let encoder = encoder(for: next)
      encoders[next.layer] = encoder
      latest.map(encoder.encode)
    }
  }

  private func push(_ samples: UnsafePointer<Float>, frames: Int) {
    library?.pushScreenAudio(
      samples, frames: frames, channels: SharedAudioConverter.channels, connection: connection)
  }

  private func encode(_ image: CapturedImage) {
    lock.lock()
    latest = image
    let encoders = Array(encoders.values)
    lock.unlock()
    encoders.forEach { $0.encode(image) }
  }

  private func encoder(for control: LayerControl) -> VideoEncoder {
    VideoEncoder(
      control: control, requested: requested, screen: screen,
      output: { [weak self] frame in
        if let self {
          library?.push(frame, connection: connection)
        }
      },
      failed: { [weak self] codec in
        if let self {
          library?.codecFailed(codec, connection: connection, encodes: true)
        }
      })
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
