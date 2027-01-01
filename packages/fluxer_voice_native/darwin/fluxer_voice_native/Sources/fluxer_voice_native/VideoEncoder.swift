import CoreVideo
import Foundation

struct EncodedFrame {
  let layer: UInt8
  let format: EncoderFormat
  let unit: EncodedUnit
  let capturedMicros: UInt64
  let bitrate: Int
  let encodeMicros: Int
  let hardware: Bool
}

final class VideoEncoder {
  private static let retryInterval: DispatchTimeInterval = .seconds(1)
  private static let repeatInterval: DispatchTimeInterval = .seconds(1)
  private static let repeatLeeway: DispatchTimeInterval = .milliseconds(200)
  private static let stillAfter: DispatchTimeInterval = .milliseconds(700)
  private static let pendingMax = 3
  private static let failuresMax = 3

  private let screen: Bool
  private let output: (EncodedFrame) -> Void
  private let failed: (VideoCodec) -> Void
  private let queue = DispatchQueue(label: "com.fluxer.voice.encoder", qos: .userInitiated)
  private var encoder: FrameEncoder?
  private var format: EncoderFormat?
  private var bitrate = 0
  private var control: LayerControl
  private var requested: EncoderLimits
  private var keyframeWanted = true
  private var lastMicros: UInt64?
  private var lastFinished: UInt64 = 0
  private var retryAt = DispatchTime.now()
  private var pending = 0
  private var failures = 0
  private var picture: CapturedImage?
  private let lock = NSLock()
  private var newest: CapturedImage?
  private var repeatTimer: DispatchSourceTimer?
  private var stillSince = DispatchTime.now()

  init(
    control: LayerControl, requested: EncoderLimits, screen: Bool,
    output: @escaping (EncodedFrame) -> Void, failed: @escaping (VideoCodec) -> Void
  ) {
    self.control = control
    self.requested = requested
    self.screen = screen
    self.output = output
    self.failed = failed
  }

  deinit {
    repeatTimer?.cancel()
  }

  func apply(_ next: LayerControl, requested limits: EncoderLimits) {
    queue.async { [self] in
      keyframeWanted = keyframeWanted || next.keyframe || (next.active && !control.active)
      if next.codec != control.codec {
        failures = 0
        retryAt = .now()
      }
      control = next
      requested = limits
      if !next.active {
        close()
        stopRepeating()
      } else if keyframeWanted {
        repeatPicture()
      }
    }
  }

  func requestKeyframe() {
    queue.async { [self] in
      keyframeWanted = true
      repeatPicture()
    }
  }

  func encode(_ next: CapturedImage) {
    lock.lock()
    let scheduled = newest != nil
    newest = next
    lock.unlock()
    guard !scheduled else {
      return
    }
    queue.async { [self] in
      lock.lock()
      let next = newest ?? next
      newest = nil
      lock.unlock()
      picture = next
      if control.active, pending < Self.pendingMax, isDue(next.micros) {
        encode(next, micros: max(next.micros, lastMicros.map { $0 + 1 } ?? 0))
      }
    }
  }

  private func startRepeating() {
    let timer = DispatchSource.makeTimerSource(queue: queue)
    timer.schedule(
      deadline: .now() + Self.repeatInterval, repeating: Self.repeatInterval,
      leeway: Self.repeatLeeway)
    timer.setEventHandler { [weak self] in
      if let self, .now() >= stillSince + Self.stillAfter {
        repeatPicture()
      }
    }
    timer.activate()
    repeatTimer = timer
  }

  private func stopRepeating() {
    repeatTimer?.cancel()
    repeatTimer = nil
  }

  private func repeatPicture() {
    if control.active, pending == 0, let picture {
      encode(picture, micros: max(picture.microsNow, lastMicros.map { $0 + 1 } ?? 0))
    }
  }

  private func encode(_ picture: CapturedImage, micros: UInt64) {
    stillSince = .now()
    if screen, repeatTimer == nil {
      startRepeating()
    }
    guard DispatchTime.now() >= retryAt, let image = picture.pixels,
      let encoder = ready(for: image)
    else {
      return
    }
    lastMicros = micros
    let keyframe = keyframeWanted
    keyframeWanted = false
    pending += 1
    let started = DispatchTime.now().uptimeNanoseconds
    encoder.encode(image, micros: micros, keyframe: keyframe) { [weak self] result in
      self?.queue.async {
        self?.finish(result, by: encoder, keyframe: keyframe, micros: micros, started: started)
      }
    }
  }

  private func ready(for image: CVPixelBuffer) -> FrameEncoder? {
    let limits = requested.limited(by: control.limits)
    let wanted = control.format(
      for: CVPixelBufferGetWidth(image), CVPixelBufferGetHeight(image), limits: limits,
      screen: screen)
    if let encoder, wanted == format {
      if limits.bitrate != bitrate {
        bitrate = limits.bitrate
        encoder.setBitrate(bitrate)
      }
      return encoder
    }
    close()
    bitrate = limits.bitrate
    format = wanted
    encoder =
      wanted.codec == .vp8
      ? SoftwareEncoder(format: wanted, bitrate: bitrate)
      : VideoToolboxEncoder(format: wanted, bitrate: bitrate, colours: image)
    keyframeWanted = true
    if encoder == nil {
      fail()
    }
    return encoder
  }

  private func isDue(_ micros: UInt64) -> Bool {
    let limit = format?.framerate ?? control.limits.maxFramerate
    guard let lastMicros, limit > 0, micros > lastMicros else {
      return true
    }
    let interval = 1_000_000 / UInt64(limit)
    return micros - lastMicros >= interval * 9 / 10
  }

  private func finish(
    _ result: EncodeResult, by finished: FrameEncoder, keyframe: Bool, micros: UInt64,
    started: UInt64
  ) {
    pending -= 1
    let now = DispatchTime.now().uptimeNanoseconds
    let busy = now - min(now, max(started, lastFinished))
    lastFinished = now
    guard finished === encoder, let format else {
      return
    }
    switch result {
    case .unit(let unit):
      failures = 0
      output(
        EncodedFrame(
          layer: control.layer, format: format, unit: unit, capturedMicros: micros,
          bitrate: bitrate, encodeMicros: Int(busy / 1_000), hardware: finished.isHardware))
    case .skipped:
      keyframeWanted = keyframeWanted || keyframe
    case .failed:
      keyframeWanted = true
      close()
      fail()
    }
  }

  private func fail() {
    let background = AppActivity.shared.isInBackground
    if !background {
      failures += 1
    }
    if background || failures > 1 {
      retryAt = .now() + Self.retryInterval
    }
    if !background, failures == Self.failuresMax {
      failed(control.codec)
    }
  }

  private func close() {
    encoder?.close()
    encoder = nil
    format = nil
  }
}
