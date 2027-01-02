import Foundation
import WebRTC
import flutter_webrtc

final class TrackCapture: NSObject, CaptureSource, RTCVideoRenderer {
  private let track: LocalVideoTrack
  private let output: (CapturedImage) -> Void
  private let pixels = FramePixels()
  private let conversion = NSLock()
  #if os(iOS)
    private let rotator = PixelRotator()
  #endif

  init?(trackId: String, output: @escaping (CapturedImage) -> Void) {
    guard
      let track = FlutterWebRTCPlugin.sharedSingleton()?.localTracks?[trackId] as? LocalVideoTrack
    else {
      return nil
    }
    self.track = track
    self.output = output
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
      output(
        CapturedImage(micros: micros) { [pixels, rotator, conversion] in
          conversion.lock()
          defer { conversion.unlock() }
          return pixels.pixels(of: frame).flatMap {
            rotator.upright($0, rotation: frame.rotation)
          }
        })
    #else
      output(
        CapturedImage(micros: micros) { [pixels, conversion] in
          conversion.lock()
          defer { conversion.unlock() }
          return pixels.pixels(of: frame)
        })
    #endif
  }
}
