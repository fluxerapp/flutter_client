#if os(iOS)
  import VideoToolbox
  import WebRTC

  final class PixelRotator {
    private var session: VTPixelRotationSession?
    private var pool: CVPixelBufferPool?
    private var poolSize = (width: 0, height: 0)

    func upright(_ image: CVPixelBuffer, rotation: RTCVideoRotation) -> CVPixelBuffer? {
      let turn: CFString
      switch rotation {
      case ._90: turn = kVTRotation_CW90
      case ._180: turn = kVTRotation_180
      case ._270: turn = kVTRotation_CCW90
      default: return image
      }
      let sideways = rotation != ._180
      let width = sideways ? CVPixelBufferGetHeight(image) : CVPixelBufferGetWidth(image)
      let height = sideways ? CVPixelBufferGetWidth(image) : CVPixelBufferGetHeight(image)
      guard
        let output = output(
          width: width, height: height, format: CVPixelBufferGetPixelFormatType(image))
      else {
        return nil
      }
      if session == nil {
        VTPixelRotationSessionCreate(kCFAllocatorDefault, &session)
      }
      guard let session else {
        return nil
      }
      VTSessionSetProperty(session, key: kVTPixelRotationPropertyKey_Rotation, value: turn)
      return VTPixelRotationSessionRotateImage(session, image, output) == noErr ? output : nil
    }

    private func output(width: Int, height: Int, format: OSType) -> CVPixelBuffer? {
      if pool == nil || poolSize != (width, height) {
        let attributes: [CFString: Any] = [
          kCVPixelBufferPixelFormatTypeKey: format,
          kCVPixelBufferWidthKey: width,
          kCVPixelBufferHeightKey: height,
          kCVPixelBufferIOSurfacePropertiesKey: [CFString: Any]()
        ]
        pool = nil
        CVPixelBufferPoolCreate(nil, nil, attributes as CFDictionary, &pool)
        poolSize = (width, height)
      }
      guard let pool else {
        return nil
      }
      var output: CVPixelBuffer?
      CVPixelBufferPoolCreatePixelBuffer(nil, pool, &output)
      return output
    }
  }
#endif
