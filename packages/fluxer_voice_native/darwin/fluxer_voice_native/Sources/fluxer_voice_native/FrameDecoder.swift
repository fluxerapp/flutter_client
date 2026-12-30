import CoreVideo
import Foundation

enum DecodeResult {
  case image(CVPixelBuffer)
  case dropped
  case failed
}

protocol FrameDecoder: AnyObject {
  var isHardware: Bool { get }

  func decode(_ frame: RemoteFrame, completion: @escaping (DecodeResult) -> Void)
}
