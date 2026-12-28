import AVFoundation
import WebRTC
import flutter_webrtc

final class MultitaskingCamera {
  private let observation: NSKeyValueObservation?

  init(plugin: FlutterWebRTCPlugin?) {
    observation = plugin?.observe(\.videoCapturer) { plugin, _ in
      guard let session = plugin.videoCapturer?.captureSession,
            session.isMultitaskingCameraAccessSupported
      else {
        return
      }
      session.isMultitaskingCameraAccessEnabled = true
    }
  }
}
