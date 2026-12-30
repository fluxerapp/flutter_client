import CoreVideo
import Foundation

final class CapturedImage {
  let micros: UInt64
  private let shownAt = DispatchTime.now()
  private let lock = NSLock()
  private let load: () -> CVPixelBuffer?
  private var loaded = false
  private var image: CVPixelBuffer?

  init(micros: UInt64, load: @escaping () -> CVPixelBuffer?) {
    self.micros = micros
    self.load = load
  }

  var pixels: CVPixelBuffer? {
    lock.lock()
    defer { lock.unlock() }
    if !loaded {
      loaded = true
      image = load()
    }
    return image
  }

  var microsNow: UInt64 {
    micros + (DispatchTime.now().uptimeNanoseconds - shownAt.uptimeNanoseconds) / 1_000
  }
}
