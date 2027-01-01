import CoreVideo
import WebRTC

final class FramePixels {
  private static let colours: [CFString: CFString] = [
    kCVImageBufferYCbCrMatrixKey: kCVImageBufferYCbCrMatrix_ITU_R_601_4,
    kCVImageBufferColorPrimariesKey: kCVImageBufferColorPrimaries_ITU_R_709_2,
    kCVImageBufferTransferFunctionKey: kCVImageBufferTransferFunction_ITU_R_709_2
  ]

  private let pool = PixelPool()

  func pixels(of frame: RTCVideoFrame) -> CVPixelBuffer? {
    if let buffer = frame.buffer as? RTCCVPixelBuffer {
      return buffer.pixelBuffer
    }
    return copy(frame.buffer.toI420())
  }

  private func copy(_ image: RTCI420BufferProtocol) -> CVPixelBuffer? {
    let width = image.width & ~1
    let height = image.height & ~1
    guard width > 0, height > 0,
      let output = pool.buffer(
        width: Int(width), height: Int(height),
        format: kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange),
      CVPixelBufferLockBaseAddress(output, []) == kCVReturnSuccess
    else {
      return nil
    }
    defer { CVPixelBufferUnlockBaseAddress(output, []) }
    guard let luma = CVPixelBufferGetBaseAddressOfPlane(output, 0),
      let chroma = CVPixelBufferGetBaseAddressOfPlane(output, 1)
    else {
      return nil
    }
    RTCYUVHelper.i420(
      toNV12: image.dataY, srcStrideY: image.strideY,
      srcU: image.dataU, srcStrideU: image.strideU,
      srcV: image.dataV, srcStrideV: image.strideV,
      dstY: luma.assumingMemoryBound(to: UInt8.self),
      dstStrideY: Int32(CVPixelBufferGetBytesPerRowOfPlane(output, 0)),
      dstUV: chroma.assumingMemoryBound(to: UInt8.self),
      dstStrideUV: Int32(CVPixelBufferGetBytesPerRowOfPlane(output, 1)),
      width: width, height: height)
    CVBufferSetAttachments(output, Self.colours as CFDictionary, .shouldPropagate)
    return output
  }
}
