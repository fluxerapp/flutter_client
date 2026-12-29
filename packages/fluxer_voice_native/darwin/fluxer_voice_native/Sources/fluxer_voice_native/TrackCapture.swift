import Foundation
import WebRTC
import flutter_webrtc

final class TrackCapture: NSObject, RTCVideoRenderer {
  private let track: LocalVideoTrack
  private let encoder: VideoEncoder
  private let pixels = FramePixels()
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
    guard let frame else {
      return
    }
    let micros = UInt64(max(0, frame.timeStampNs)) / 1_000
    #if os(iOS)
      encoder.encode(micros: micros) { [pixels, rotator] in
        pixels.pixels(of: frame).flatMap { rotator.upright($0, rotation: frame.rotation) }
      }
    #else
      encoder.encode(micros: micros) { [pixels] in
        pixels.pixels(of: frame)
      }
    #endif
  }
}
