import Foundation

struct RemoteFrame {
  let connection: Int64
  let sessionId: String
  let codec: VideoCodec
  let data: Data
  let keyframe: Bool
}

protocol EngineLibraryDelegate: AnyObject {
  func engineLibrary(_ library: EngineLibrary, received frame: RemoteFrame)
  func engineLibrary(_ library: EngineLibrary, changed control: LayerControl)
}

final class EngineLibrary {
  private typealias FrameCallback = @convention(c) (
    UnsafeMutableRawPointer?, UInt32, UnsafePointer<UInt8>?, Int, UInt8, UnsafePointer<UInt8>?,
    Int, Bool
  ) -> Void
  private typealias ControlCallback = @convention(c) (
    UnsafeMutableRawPointer?, UInt32, UInt8, UInt8, UInt8, UInt32, UInt32, UInt32, UInt32,
    UInt32, UInt64, Bool, Bool
  ) -> Void
  private typealias SetCallbacks = @convention(c) (
    UnsafeRawPointer?, UnsafeMutableRawPointer?, FrameCallback?, ControlCallback?
  ) -> Void
  private typealias PushVideo = @convention(c) (
    UnsafeRawPointer?, UInt32, UInt8, UInt8, UnsafePointer<UInt8>?, Int, UInt64, UInt32, UInt32,
    UInt32, UInt32, UInt32, UInt8, UInt8, Bool, Bool
  ) -> Void
  private typealias ReportDecoded = @convention(c) (
    UnsafeRawPointer?, UInt32, UnsafePointer<UInt8>?, Int, UInt32, UInt32, UInt32, Bool, Bool
  ) -> Void
  private typealias CodecFailed = @convention(c) (UnsafeRawPointer?, UInt32, UInt8, Bool) -> Void
  private typealias PushScreenAudio = @convention(c) (
    UnsafeRawPointer?, UInt32, UnsafePointer<Float>?, Int, UInt32
  ) -> Void

  private typealias Retire = @convention(c) (UnsafeRawPointer?) -> Void

  weak var delegate: EngineLibraryDelegate?

  private let engine: UnsafeRawPointer
  private let setCallbacks: SetCallbacks
  private let pushVideo: PushVideo
  private let reportDecoded: ReportDecoded
  private let reportCodecFailed: CodecFailed
  private let pushScreenAudio: PushScreenAudio
  private let retireEngine: Retire
  private let lock = NSLock()
  private var attached = true

  init?(address: Int64) {
    guard let engine = UnsafeRawPointer(bitPattern: Int(address)),
      let setCallbacks = EngineSymbols.find("fluxer_voice_set_video_callbacks", as: SetCallbacks.self),
      let pushVideo = EngineSymbols.find("fluxer_voice_push_video", as: PushVideo.self),
      let reportDecoded = EngineSymbols.find(
        "fluxer_voice_report_decoded", as: ReportDecoded.self),
      let reportCodecFailed = EngineSymbols.find(
        "fluxer_voice_codec_failed", as: CodecFailed.self),
      let pushScreenAudio = EngineSymbols.find(
        "fluxer_voice_push_screen_audio", as: PushScreenAudio.self),
      let retireEngine = EngineSymbols.find("fluxer_voice_retire", as: Retire.self)
    else {
      return nil
    }
    self.engine = engine
    self.setCallbacks = setCallbacks
    self.pushVideo = pushVideo
    self.reportDecoded = reportDecoded
    self.reportCodecFailed = reportCodecFailed
    self.pushScreenAudio = pushScreenAudio
    self.retireEngine = retireEngine
    setCallbacks(
      engine, Unmanaged.passUnretained(self).toOpaque(),
      { context, connection, session, sessionLength, codec, data, dataLength, keyframe in
        guard let context, let session, let data, let codec = VideoCodec(rawValue: codec) else {
          return
        }
        let library = Unmanaged<EngineLibrary>.fromOpaque(context).takeUnretainedValue()
        library.delegate?.engineLibrary(
          library,
          received: RemoteFrame(
            connection: Int64(connection),
            sessionId: String(
              decoding: UnsafeBufferPointer(start: session, count: sessionLength), as: UTF8.self),
            codec: codec,
            data: Data(bytes: data, count: dataLength),
            keyframe: keyframe
          ))
      },
      {
        context, connection, layer, codec, _, scale, bitrate, framerate, longEdge,
        shortEdge, pixels, active, keyframe in
        guard let context, let codec = VideoCodec(rawValue: codec) else {
          return
        }
        let library = Unmanaged<EngineLibrary>.fromOpaque(context).takeUnretainedValue()
        library.delegate?.engineLibrary(
          library,
          changed: LayerControl(
            connection: Int64(connection),
            layer: layer,
            codec: codec,
            scale: Double(scale) / 1_000,
            limits: EncoderLimits(
              maxLongEdge: Int(longEdge), maxPixels: Int(clamping: pixels),
              maxFramerate: Int(framerate), bitrate: Int(bitrate)),
            maxShortEdge: Int(shortEdge),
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
      let format = frame.format
      frame.unit.data.withUnsafeBytes { (bytes: UnsafeRawBufferPointer) in
        pushVideo(
          engine, UInt32(connection), frame.layer, format.codec.rawValue,
          bytes.bindMemory(to: UInt8.self).baseAddress, bytes.count, frame.capturedMicros,
          UInt32(format.width), UInt32(format.height), UInt32(format.framerate),
          UInt32(clamping: frame.bitrate), UInt32(clamping: frame.encodeMicros),
          frame.unit.temporalId, frame.unit.temporalLayers, frame.hardware, frame.unit.keyframe)
      }
    }
  }

  func reportDecoded(
    _ stream: VideoStream.Key, width: Int, height: Int, micros: Int, hardware: Bool
  ) {
    report(
      stream, width: width, height: height, micros: micros, hardware: hardware,
      needsKeyframe: false)
  }

  func requestKeyframe(_ stream: VideoStream.Key) {
    report(stream, width: 0, height: 0, micros: 0, hardware: false, needsKeyframe: true)
  }

  func codecFailed(_ codec: VideoCodec, connection: Int64, encodes: Bool) {
    whileAttached {
      reportCodecFailed(engine, UInt32(connection), codec.rawValue, encodes)
    }
  }

  private func report(
    _ stream: VideoStream.Key, width: Int, height: Int, micros: Int, hardware: Bool,
    needsKeyframe: Bool
  ) {
    whileAttached {
      var session = stream.sessionId
      session.withUTF8 { bytes in
        reportDecoded(
          engine, UInt32(stream.connection), bytes.baseAddress, bytes.count, UInt32(width),
          UInt32(height),
          UInt32(clamping: micros), hardware, needsKeyframe)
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
}
