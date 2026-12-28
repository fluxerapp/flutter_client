import Foundation
import WebRTC
import flutter_webrtc

final class TrackCapture: NSObject, RTCVideoRenderer {
  private let track: LocalVideoTrack
  private let encoder: VideoEncoder
  #if os(iOS)
    private let rotator = PixelRotator()
  #endif

  init?(trackId: String, encoder: VideoEncoder) {
    guard
      let track = FlutterWebRTCPlugin.sharedSingleton()?.localTracks?[trackId] as? LocalVideoTrack
    else {
      return nil
    }
    self.track = track
    self.encoder = encoder
    super.init()
    track.add(self)
  }

  func stop() {
    track.remove(self)
  }

  func setSize(_ size: CGSize) {}

  func renderFrame(_ frame: RTCVideoFrame?) {
    guard let frame, let buffer = frame.buffer as? RTCCVPixelBuffer else {
      return
    }
    let micros = UInt64(max(0, frame.timeStampNs)) / 1_000
    #if os(iOS)
      let rotation = frame.rotation
      encoder.encode(buffer.pixelBuffer, micros: micros) { [rotator] image in
        rotator.upright(image, rotation: rotation)
      }
    #else
      encoder.encode(buffer.pixelBuffer, micros: micros)
    #endif
  }
}
