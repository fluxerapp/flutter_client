import CoreVideo
import Foundation

protocol VideoOutput: AnyObject {
  func show(_ image: CVPixelBuffer)
}

final class VideoStream {
  struct Key: Hashable {
    let connection: Int64
    let sessionId: String
  }

  private static let waitingMax = 30

  let key: Key

  private let library: EngineLibrary
  private let queue = DispatchQueue(label: "com.fluxer.voice.decoder", qos: .userInitiated)
  private let decoder = VideoDecoder()
  private let lock = NSLock()
  private var outputs: [VideoOutput] = []
  private var current: CVPixelBuffer?
  private var waiting = 0
  private var overflowed = false

  init(key: Key, library: EngineLibrary) {
    self.key = key
    self.library = library
    requestKeyframe()
  }

  var latest: CVPixelBuffer? {
    lock.lock()
    defer { lock.unlock() }
    return current
  }

  var isIdle: Bool {
    lock.lock()
    defer { lock.unlock() }
    return outputs.isEmpty
  }

  func add(_ output: VideoOutput) {
    lock.lock()
    outputs.append(output)
    let image = current
    lock.unlock()
    image.map(output.show)
  }

  func remove(_ output: VideoOutput) {
    lock.lock()
    outputs.removeAll { $0 === output }
    lock.unlock()
  }

  func receive(_ frame: RemoteFrame) {
    guard accept(frame) else {
      return
    }
    queue.async { [self] in
      defer { finishWaiting() }
      let started = DispatchTime.now().uptimeNanoseconds
      let failure = decoder.decode(frame) { [weak self] decoder, result in
        let micros = Int((DispatchTime.now().uptimeNanoseconds - started) / 1_000)
        self?.finish(result, by: decoder, codec: frame.codec, micros: micros)
      }
      recover(from: failure, codec: frame.codec)
    }
  }

  private func accept(_ frame: RemoteFrame) -> Bool {
    lock.lock()
    if overflowed && frame.keyframe && waiting < Self.waitingMax {
      overflowed = false
    }
    let overflows = !overflowed && waiting >= Self.waitingMax
    overflowed = overflowed || overflows
    let accepted = !overflowed
    if accepted {
      waiting += 1
    }
    lock.unlock()
    if overflows {
      queue.async { [self] in
        requestKeyframe()
      }
    }
    return accepted
  }

  private func finishWaiting() {
    lock.lock()
    waiting -= 1
    let drained = overflowed && waiting == 0
    lock.unlock()
    if drained {
      requestKeyframe()
    }
  }

  private func finish(
    _ result: DecodeResult, by current: FrameDecoder, codec: VideoCodec, micros: Int
  ) {
    switch result {
    case .image(let image):
      show(image, micros: micros, hardware: current.isHardware)
      queue.async { [self] in
        decoder.succeeded(current)
      }
    case .dropped:
      requestKeyframe()
    case .failed:
      queue.async { [self] in
        recover(from: decoder.failed(current), codec: codec)
      }
    }
  }

  private func recover(from failure: VideoDecoder.Failure?, codec: VideoCodec) {
    switch failure {
    case .needsKeyframe:
      requestKeyframe()
    case .codecUnusable:
      library.codecFailed(codec, connection: key.connection, encodes: false)
      requestKeyframe()
    case nil:
      break
    }
  }

  private func show(_ image: CVPixelBuffer, micros: Int, hardware: Bool) {
    lock.lock()
    current = image
    let targets = outputs
    lock.unlock()
    library.reportDecoded(
      key, width: CVPixelBufferGetWidth(image), height: CVPixelBufferGetHeight(image),
      micros: micros, hardware: hardware)
    targets.forEach { $0.show(image) }
  }

  private func requestKeyframe() {
    library.requestKeyframe(key)
  }
}
