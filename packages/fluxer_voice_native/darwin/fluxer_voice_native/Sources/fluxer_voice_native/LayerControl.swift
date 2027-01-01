import Foundation

struct LayerControl {
  let connection: Int64
  let layer: UInt8
  let codec: VideoCodec
  let scale: Double
  let limits: EncoderLimits
  let maxShortEdge: Int
  let active: Bool
  let keyframe: Bool
}

struct EncoderFormat: Equatable {
  let codec: VideoCodec
  let width: Int
  let height: Int
  let framerate: Int
  let screen: Bool
}

extension LayerControl {
  private static let framerateDefault = 30

  func format(
    for width: Int, _ height: Int, limits: EncoderLimits, screen: Bool
  ) -> EncoderFormat {
    let size = limits.size(for: width, height, maxShortEdge: maxShortEdge, scale: scale)
    let wanted = limits.maxFramerate > 0 ? limits.maxFramerate : Self.framerateDefault
    return EncoderFormat(
      codec: codec, width: size.width, height: size.height,
      framerate: min(wanted, codec.maxFramerate(width: size.width, height: size.height)),
      screen: screen)
  }
}
