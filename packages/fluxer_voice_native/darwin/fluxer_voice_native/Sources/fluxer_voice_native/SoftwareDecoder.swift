import CoreVideo
import Foundation

final class SoftwareDecoder: FrameDecoder {
  private static let hdHeight = 720
  private static let matrix709: UInt32 = 1

  let isHardware = false

  private let codecs: SoftwareCodecs
  private let decoder: OpaquePointer
  private let pool = PixelPool()
  private let converter = PixelScaler()

  init?(codec: VideoCodec) {
    guard let codecs = SoftwareCodecs.shared, let decoder = codecs.openDecoder(codec.rawValue)
    else {
      return nil
    }
    self.codecs = codecs
    self.decoder = decoder
  }

  deinit {
    codecs.closeDecoder(decoder)
  }

  func decode(_ frame: RemoteFrame, completion: @escaping (DecodeResult) -> Void) {
    completion(decode(frame.data))
  }

  private func decode(_ data: Data) -> DecodeResult {
    var decoded = SoftwareCodecs.Decoded()
    let status = data.withUnsafeBytes { (bytes: UnsafeRawBufferPointer) in
      codecs.decode(
        decoder, bytes.bindMemory(to: UInt8.self).baseAddress, bytes.count, &decoded)
    }
    guard status >= 0 else {
      return .failed
    }
    guard status == 1 else {
      return .dropped
    }
    return picture(decoded).map(DecodeResult.image) ?? .failed
  }

  private func picture(_ decoded: SoftwareCodecs.Decoded) -> CVPixelBuffer? {
    let width = Int(decoded.width)
    let height = Int(decoded.height)
    guard
      let output = pool.buffer(
        width: width, height: height,
        format: decoded.fullRange != 0
          ? kCVPixelFormatType_420YpCbCr8BiPlanarFullRange
          : kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange),
      copy(to: output)
    else {
      return nil
    }
    let is709 =
      decoded.matrix == Self.matrix709 || decoded.matrix == 0 && height >= Self.hdHeight
    let matrix =
      is709 ? kCVImageBufferYCbCrMatrix_ITU_R_709_2 : kCVImageBufferYCbCrMatrix_ITU_R_601_4
    CVBufferSetAttachment(output, kCVImageBufferYCbCrMatrixKey, matrix, .shouldPropagate)
    return is709
      ? converter.transferred(
        output, width: width, height: height, format: kCVPixelFormatType_32BGRA)
      : output
  }

  private func copy(to output: CVPixelBuffer) -> Bool {
    guard CVPixelBufferLockBaseAddress(output, []) == kCVReturnSuccess else {
      return false
    }
    defer { CVPixelBufferUnlockBaseAddress(output, []) }
    guard let luma = CVPixelBufferGetBaseAddressOfPlane(output, 0),
      let chroma = CVPixelBufferGetBaseAddressOfPlane(output, 1)
    else {
      return false
    }
    return codecs.copyPicture(
      decoder, luma.assumingMemoryBound(to: UInt8.self),
      CVPixelBufferGetBytesPerRowOfPlane(output, 0), chroma.assumingMemoryBound(to: UInt8.self),
      CVPixelBufferGetBytesPerRowOfPlane(output, 1))
  }
}
