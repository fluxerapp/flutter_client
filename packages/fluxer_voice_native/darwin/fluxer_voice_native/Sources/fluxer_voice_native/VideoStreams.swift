import Foundation

final class VideoStreams {
  private let lock = NSLock()
  private var streams: [VideoStream.Key: VideoStream] = [:]

  func stream(_ key: VideoStream.Key, library: EngineLibrary) -> VideoStream {
    lock.lock()
    defer { lock.unlock() }
    if let stream = streams[key] {
      return stream
    }
    let stream = VideoStream(key: key, library: library)
    streams[key] = stream
    return stream
  }

  func remove(_ output: VideoOutput, from key: VideoStream.Key) {
    lock.lock()
    defer { lock.unlock() }
    guard let stream = streams[key] else {
      return
    }
    stream.remove(output)
    if stream.isIdle {
      streams[key] = nil
    }
  }

  func removeAll() {
    lock.lock()
    defer { lock.unlock() }
    streams.removeAll()
  }

  func receive(_ frame: RemoteFrame) {
    lock.lock()
    let stream = streams[
      VideoStream.Key(connection: frame.connection, sessionId: frame.sessionId)]
    lock.unlock()
    stream?.receive(frame)
  }
}
