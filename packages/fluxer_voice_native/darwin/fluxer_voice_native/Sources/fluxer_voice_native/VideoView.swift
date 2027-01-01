import CoreVideo
import Foundation

#if os(iOS)
  import Flutter
#else
  import FlutterMacOS
#endif

final class VideoView: NSObject, FlutterTexture, VideoOutput {
  let stream: VideoStream
  var id: Int64 = -1

  private let frameAvailable: (Int64) -> Void
  private let sizeChanged: (Int64, Int, Int) -> Void
  private let lock = NSLock()
  private var size = (width: 0, height: 0)

  init(
    stream: VideoStream, frameAvailable: @escaping (Int64) -> Void,
    sizeChanged: @escaping (Int64, Int, Int) -> Void
  ) {
    self.stream = stream
    self.frameAvailable = frameAvailable
    self.sizeChanged = sizeChanged
  }

  func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
    stream.latest.map(Unmanaged.passRetained)
  }

  func show(_ image: CVPixelBuffer) {
    let next = (width: CVPixelBufferGetWidth(image), height: CVPixelBufferGetHeight(image))
    lock.lock()
    let resized = size != next
    size = next
    lock.unlock()
    if resized {
      sizeChanged(id, next.width, next.height)
    }
    frameAvailable(id)
  }
}
