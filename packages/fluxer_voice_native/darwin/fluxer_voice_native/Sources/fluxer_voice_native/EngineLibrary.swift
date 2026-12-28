import Darwin
import Foundation

struct RemoteFrame {
  let connection: Int64
  let sessionId: String
  let data: Data
  let keyframe: Bool
}

struct EncoderControl {
  let connection: Int64
  let limits: EncoderLimits
  let active: Bool
  let keyframe: Bool
}

protocol EngineLibraryDelegate: AnyObject {
  func engineLibrary(_ library: EngineLibrary, received frame: RemoteFrame)
  func engineLibrary(_ library: EngineLibrary, changed control: EncoderControl)
}

final class EngineLibrary {
  private typealias FrameCallback = @convention(c) (
    UnsafeMutableRawPointer?, UInt32, UnsafePointer<UInt8>?, Int, UnsafePointer<UInt8>?, Int,
    Bool
  ) -> Void
  private typealias ControlCallback = @convention(c) (
    UnsafeMutableRawPointer?, UInt32, UInt32, UInt32, UInt32, UInt64, Bool, Bool
  ) -> Void
  private typealias SetCallbacks = @convention(c) (
    UnsafeRawPointer?, UnsafeMutableRawPointer?, FrameCallback?, ControlCallback?
  ) -> Void
  private typealias PushVideo = @convention(c) (
    UnsafeRawPointer?, UInt32, UnsafePointer<UInt8>?, Int, UInt64, UInt32, UInt32, UInt32, Bool
  ) -> Void
  private typealias ReportDecoded = @convention(c) (
    UnsafeRawPointer?, UInt32, UnsafePointer<UInt8>?, Int, UInt32, UInt32, UInt32, Bool
  ) -> Void
  private typealias PushScreenAudio = @convention(c) (
    UnsafeRawPointer?, UInt32, UnsafePointer<Float>?, Int, UInt32
  ) -> Void

  private typealias Retire = @convention(c) (UnsafeRawPointer?) -> Void

  weak var delegate: EngineLibraryDelegate?

  private let engine: UnsafeRawPointer
  private let setCallbacks: SetCallbacks
  private let pushVideo: PushVideo
  private let reportDecoded: ReportDecoded
  private let pushScreenAudio: PushScreenAudio
  private let retireEngine: Retire
  private let lock = NSLock()
  private var attached = true

  init?(address: Int64) {
    guard let engine = UnsafeRawPointer(bitPattern: Int(address)),
      let setCallbacks = Self.symbol("fluxer_voice_set_video_callbacks", as: SetCallbacks.self),
      let pushVideo = Self.symbol("fluxer_voice_push_video", as: PushVideo.self),
      let reportDecoded = Self.symbol("fluxer_voice_report_decoded", as: ReportDecoded.self),
      let pushScreenAudio = Self.symbol("fluxer_voice_push_screen_audio", as: PushScreenAudio.self),
      let retireEngine = Self.symbol("fluxer_voice_retire", as: Retire.self)
    else {
      return nil
    }
    self.engine = engine
    self.setCallbacks = setCallbacks
    self.pushVideo = pushVideo
    self.reportDecoded = reportDecoded
    self.pushScreenAudio = pushScreenAudio
    self.retireEngine = retireEngine
    setCallbacks(
      engine, Unmanaged.passUnretained(self).toOpaque(),
      { context, connection, session, sessionLength, data, dataLength, keyframe in
        guard let context, let session, let data else {
          return
        }
        let library = Unmanaged<EngineLibrary>.fromOpaque(context).takeUnretainedValue()
        library.delegate?.engineLibrary(
          library,
          received: RemoteFrame(
            connection: Int64(connection),
            sessionId: String(
              decoding: UnsafeBufferPointer(start: session, count: sessionLength), as: UTF8.self),
            data: Data(bytes: data, count: dataLength),
            keyframe: keyframe
          ))
      },
      {
        context, connection, bitrate, framerate, longEdge, pixels, active, keyframe in
        guard let context else {
          return
        }
        let library = Unmanaged<EngineLibrary>.fromOpaque(context).takeUnretainedValue()
        library.delegate?.engineLibrary(
          library,
          changed: EncoderControl(
            connection: Int64(connection),
            limits: EncoderLimits(
              maxLongEdge: Int(longEdge), maxPixels: Int(clamping: pixels),
              maxFramerate: Int(framerate), bitrate: Int(bitrate)),
            active: active,
            keyframe: keyframe
          ))
      })
  }

  func retire() {
    lock.lock()
    defer { lock.unlock() }
    if attached {
      retireEngine(engine)
    }
  }

  func detach() {
    lock.lock()
    defer { lock.unlock() }
    guard attached else {
      return
    }
    attached = false
    setCallbacks(engine, nil, nil, nil)
  }

  func push(_ frame: EncodedFrame, connection: Int64) {
    whileAttached {
      frame.data.withUnsafeBytes { (bytes: UnsafeRawBufferPointer) in
        pushVideo(
          engine, UInt32(connection), bytes.bindMemory(to: UInt8.self).baseAddress, bytes.count,
          frame.capturedMicros, UInt32(frame.width), UInt32(frame.height), UInt32(frame.framerate),
          frame.keyframe)
      }
    }
  }

  func reportDecoded(_ stream: VideoStream.Key, width: Int, height: Int, micros: Int) {
    report(stream, width: width, height: height, micros: micros, needsKeyframe: false)
  }

  func requestKeyframe(_ stream: VideoStream.Key) {
    report(stream, width: 0, height: 0, micros: 0, needsKeyframe: true)
  }

  private func report(
    _ stream: VideoStream.Key, width: Int, height: Int, micros: Int, needsKeyframe: Bool
  ) {
    whileAttached {
      var session = stream.sessionId
      session.withUTF8 { bytes in
        reportDecoded(
          engine, UInt32(stream.connection), bytes.baseAddress, bytes.count, UInt32(width),
          UInt32(height),
          UInt32(clamping: micros), needsKeyframe)
      }
    }
  }

  func pushScreenAudio(_ samples: UnsafePointer<Float>, frames: Int, channels: Int, connection: Int64)
  {
    whileAttached {
      pushScreenAudio(engine, UInt32(connection), samples, frames, UInt32(channels))
    }
  }

  private func whileAttached(_ body: () -> Void) {
    lock.lock()
    defer { lock.unlock() }
    if attached {
      body()
    }
  }

  private static func symbol<T>(_ name: String, as type: T.Type) -> T? {
    guard let address = dlsym(UnsafeMutableRawPointer(bitPattern: -2), name) else {
      return nil
    }
    return unsafeBitCast(address, to: type)
  }
}
