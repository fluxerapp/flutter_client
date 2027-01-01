import CoreVideo
import VideoToolbox

final class PixelScaler {
  private var session: VTPixelTransferSession?
  private let pool = PixelPool()

  deinit {
    if let session {
      VTPixelTransferSessionInvalidate(session)
    }
  }

  func scaled(_ image: CVPixelBuffer, width: Int, height: Int) -> CVPixelBuffer? {
    let format = kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange
    let matrix = CVBufferCopyAttachment(image, kCVImageBufferYCbCrMatrixKey, nil)
    let needsMatrix = matrix.map { !CFEqual($0, kCVImageBufferYCbCrMatrix_ITU_R_601_4) } ?? false
    if CVPixelBufferGetWidth(image) == width, CVPixelBufferGetHeight(image) == height,
      CVPixelBufferGetPixelFormatType(image) == format, !needsMatrix
    {
      return image
    }
    return transferred(image, width: width, height: height, format: format)
  }

  func transferred(
    _ image: CVPixelBuffer, width: Int, height: Int, format: OSType
  ) -> CVPixelBuffer? {
    guard let output = pool.buffer(width: width, height: height, format: format) else {
      return nil
    }
    if session == nil {
      VTPixelTransferSessionCreate(allocator: nil, pixelTransferSessionOut: &session)
      if let session {
        VTSessionSetProperty(
          session, key: kVTPixelTransferPropertyKey_DestinationYCbCrMatrix,
          value: kCVImageBufferYCbCrMatrix_ITU_R_601_4)
      }
    }
    guard let session else {
      return nil
    }
    return VTPixelTransferSessionTransferImage(session, from: image, to: output) == noErr
      ? output : nil
  }
}
