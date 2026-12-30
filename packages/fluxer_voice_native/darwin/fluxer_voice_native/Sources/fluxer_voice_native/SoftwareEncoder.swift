import CoreVideo
import Foundation

final class SoftwareEncoder: FrameEncoder {
  let isHardware = false

  private let codecs: SoftwareCodecs
  private let encoder: OpaquePointer
  private let size: (width: Int, height: Int)
  private let scaler = PixelScaler()

  init?(format: EncoderFormat, bitrate: Int) {
    guard format.codec == .vp8, let codecs = SoftwareCodecs.shared,
      let encoder = codecs.openEncoder(
        UInt32(format.width), UInt32(format.height), UInt32(format.framerate),
        UInt32(clamping: bitrate), format.screen)
    else {
      return nil
    }
    self.codecs = codecs
    self.encoder = encoder
    size = (format.width, format.height)
  }

  deinit {
    codecs.closeEncoder(encoder)
  }

  func setBitrate(_ bitrate: Int) {
    if bitrate > 0 {
      codecs.setBitrate(encoder, UInt32(clamping: bitrate))
    }
  }

  func encode(
    _ image: CVPixelBuffer, micros: UInt64, keyframe: Bool,
    completion: @escaping (EncodeResult) -> Void
  ) {
    guard let scaled = scaler.scaled(image, width: size.width, height: size.height) else {
      completion(.failed)
      return
    }
    completion(encode(scaled, micros: micros, keyframe: keyframe))
  }

  func close() {}

  private func encode(_ image: CVPixelBuffer, micros: UInt64, keyframe: Bool) -> EncodeResult {
    guard CVPixelBufferLockBaseAddress(image, .readOnly) == kCVReturnSuccess else {
      return .failed
    }
    defer { CVPixelBufferUnlockBaseAddress(image, .readOnly) }
    guard let luma = CVPixelBufferGetBaseAddressOfPlane(image, 0),
      let chroma = CVPixelBufferGetBaseAddressOfPlane(image, 1)
    else {
      return .failed
    }
    var unit = SoftwareCodecs.Encoded()
    let status = codecs.encode(
      encoder, luma.assumingMemoryBound(to: UInt8.self),
      CVPixelBufferGetBytesPerRowOfPlane(image, 0), chroma.assumingMemoryBound(to: UInt8.self),
      CVPixelBufferGetBytesPerRowOfPlane(image, 1), size.height, micros, keyframe, &unit)
    guard status >= 0 else {
      return .failed
    }
    guard status == 1, let data = unit.data else {
      return .skipped
    }
    return .unit(
      EncodedUnit(
        data: Data(bytes: data, count: unit.length), keyframe: unit.keyframe != 0,
        temporalId: UInt8(clamping: unit.temporalId),
        temporalLayers: UInt8(clamping: unit.temporalLayers)))
  }
}
