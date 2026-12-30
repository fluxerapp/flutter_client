import CoreMedia

enum VideoCodec: UInt8, CaseIterable {
  case vp8 = 1
  case vp9 = 2
  case h264 = 3
  case h265 = 4
  case av1 = 5

  var type: CMVideoCodecType {
    switch self {
    case .vp8: return 0x7670_3038
    case .vp9: return kCMVideoCodecType_VP9
    case .h264: return kCMVideoCodecType_H264
    case .h265: return kCMVideoCodecType_HEVC
    case .av1: return kCMVideoCodecType_AV1
    }
  }

  var usesNalUnits: Bool {
    self == .h264 || self == .h265
  }

  func maxFramerate(width: Int, height: Int) -> Int {
    let picture: Int
    let rate: Int
    switch self {
    case .h264, .vp8:
      picture = ((width + 15) / 16) * ((height + 15) / 16)
      rate = 2_073_600
    case .h265, .vp9, .av1:
      picture = width * height
      rate = 1_069_547_520
    }
    let fitting = rate / max(1, picture)
    return Self.framerateSteps.first { $0 <= fitting } ?? Self.framerateSteps.last ?? 15
  }

  private static let framerateSteps = [120, 60, 30, 15]
}
