import Foundation

extension VideoCodecSupport {
  init(_ codec: VideoCodec) {
    self.init(
      codec: Int64(codec.rawValue),
      hardwareEncoder: VideoToolboxEncoder.isSupported(codec),
      softwareEncoder: codec == .vp8 && SoftwareCodecs.shared != nil,
      hardwareDecoder: codec != .vp8 && VideoToolboxDecoder.isSupported(codec),
      softwareDecoder: SoftwareCodecs.shared?.decodes(codec) == true)
  }
}
