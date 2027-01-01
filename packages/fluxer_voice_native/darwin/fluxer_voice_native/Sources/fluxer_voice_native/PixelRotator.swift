#if os(iOS)
  import VideoToolbox
  import WebRTC

  final class PixelRotator {
    private var session: VTPixelRotationSession?
    private let pool = PixelPool()
    private var turned: RTCVideoRotation?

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
        let output = pool.buffer(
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
      if turned != rotation {
        turned = rotation
        VTSessionSetProperty(session, key: kVTPixelRotationPropertyKey_Rotation, value: turn)
      }
      return VTPixelRotationSessionRotateImage(session, image, output) == noErr ? output : nil
    }
  }
#endif
