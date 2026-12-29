import Foundation
import WebRTC
import flutter_webrtc

final class TrackSnapshot: NSObject, RTCVideoRenderer {
  private let track: LocalVideoTrack
  private let maxLongEdge: Int
  private let lock = NSLock()
  private var finished: ((TrackSnapshot, VideoSnapshot?) -> Void)?

  init?(
    trackId: String, maxLongEdge: Int,
    finished: @escaping (TrackSnapshot, VideoSnapshot?) -> Void
  ) {
    guard
      let track = FlutterWebRTCPlugin.sharedSingleton()?.localTracks?[trackId] as? LocalVideoTrack
    else {
      return nil
    }
    self.track = track
    self.maxLongEdge = maxLongEdge
    self.finished = finished
    super.init()
    track.add(self)
  }

  func cancel() {
    finish { nil }
  }

  func setSize(_ size: CGSize) {}

  func renderFrame(_ frame: RTCVideoFrame?) {
    if let frame {
      finish { VideoSnapshot(frame, maxLongEdge: maxLongEdge) }
    }
  }

  private func finish(_ take: () -> VideoSnapshot?) {
    lock.lock()
    let finished = finished
    self.finished = nil
    lock.unlock()
    guard let finished else {
      return
    }
    let snapshot = take()
    DispatchQueue.main.async {
      self.track.remove(self)
      finished(self, snapshot)
    }
  }
}
