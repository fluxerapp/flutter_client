import CoreVideo
import Foundation

struct EncodedUnit {
  let data: Data
  let keyframe: Bool
  var temporalId: UInt8 = 0
  var temporalLayers: UInt8 = 1
}

enum EncodeResult {
  case unit(EncodedUnit)
  case skipped
  case failed
}

protocol FrameEncoder: AnyObject {
  var isHardware: Bool { get }

  func encode(
    _ image: CVPixelBuffer, micros: UInt64, keyframe: Bool,
    completion: @escaping (EncodeResult) -> Void)

  func setBitrate(_ bitrate: Int)

  func close()
}
