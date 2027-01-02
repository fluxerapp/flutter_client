import Foundation

#if os(iOS)
  import Flutter
  import UIKit
  import fluxer_voice
#else
  import AppKit
  import FlutterMacOS
#endif

public final class FluxerVoiceNativePlugin: NSObject, FlutterPlugin {
  private let textures: FlutterTextureRegistry
  private let events: EngineFlutterApi
  private let lock = NSLock()
  private var library: EngineLibrary?
  private let streams = VideoStreams()
  private let displayGrid: DisplayGrid
  private let microphoneModes: MicrophoneModes
  private var views: [Int64: VideoView] = [:]
  private var captures: [Int64: ActiveCapture] = [:]
  private var trackSnapshot: TrackSnapshot?
  #if os(macOS)
    private let screenCursor: ScreenCursor
  #endif
  #if os(iOS)
    private lazy var audioSession = CallAudioSession { [weak self] active in
      self?.events.onAudioActive(active: active) { _ in }
    }
    private let deviceScreens: DeviceScreens
  #endif

  private init(textures: FlutterTextureRegistry, messenger: FlutterBinaryMessenger) {
    self.textures = textures
    displayGrid = DisplayGrid { textures.textureFrameAvailable($0) }
    events = EngineFlutterApi(binaryMessenger: messenger)
    microphoneModes = MicrophoneModes(messenger: messenger)
    #if os(macOS)
      screenCursor = ScreenCursor(messenger: messenger)
    #else
      deviceScreens = DeviceScreens(messenger: messenger)
    #endif
    super.init()
    _ = AppActivity.shared
    #if os(iOS)
      let willTerminate = UIApplication.willTerminateNotification
    #else
      let willTerminate = NSApplication.willTerminateNotification
    #endif
    NotificationCenter.default.addObserver(
      self, selector: #selector(retire), name: willTerminate, object: nil)
  }

  @objc private func retire() {
    library?.retire()
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    #if os(iOS)
      let messenger = registrar.messenger()
      let textures = registrar.textures()
    #else
      let messenger = registrar.messenger
      let textures = registrar.textures
    #endif
    let plugin = FluxerVoiceNativePlugin(textures: textures, messenger: messenger)
    EngineHostApiSetup.setUp(binaryMessenger: messenger, api: plugin)
    registrar.publish(plugin)
  }

  #if os(iOS)
    private func registerPip() {
      PipVideoSourceRegistry.shared.register(
        kind: PipVideoSourceDescriptor.engineVideoKind
      ) { [weak self] descriptor in
        guard let key = VideoStream.Key(pipId: descriptor.id) else {
          return nil
        }
        return PipVideo(
          open: { self?.startPip(key, output: $0) ?? false },
          close: { self?.streams.remove($0, from: key) })
      }
    }

    private func startPip(_ key: VideoStream.Key, output: VideoOutput) -> Bool {
      guard let library else {
        return false
      }
      streams.stream(key, library: library).add(output)
      return true
    }
  #endif
}

extension FluxerVoiceNativePlugin: EngineHostApi {
  func prepare() throws -> Bool {
    true
  }

  func videoCodecs(completion: @escaping (Result<[VideoCodecSupport], Error>) -> Void) {
    DispatchQueue.global(qos: .userInitiated).async {
      let codecs = VideoCodec.allCases.map(VideoCodecSupport.init)
      DispatchQueue.main.async {
        completion(.success(codecs))
      }
    }
  }

  func attach(engine: Int64) throws {
    try detach()
    guard let next = EngineLibrary(address: engine) else {
      throw PigeonError(code: "engine", message: "The voice engine is not loaded", details: nil)
    }
    next.delegate = self
    library = next
    #if os(iOS)
      registerPip()
    #endif
  }

  func detach() throws {
    library?.detach()
    library = nil
    lock.lock()
    let stopped = Array(captures.values)
    let closed = Array(views.values)
    captures.removeAll()
    views.removeAll()
    lock.unlock()
    streams.removeAll()
    stopped.forEach { $0.stop() }
    #if os(iOS)
      deviceScreens.close()
    #endif
    closed.forEach {
      displayGrid.leave($0.id)
      textures.unregisterTexture($0.id)
    }
  }

  func startAudio(speaker: Bool, completion: @escaping (Result<Bool, Error>) -> Void) {
    #if os(iOS)
      audioSession.start(speaker: speaker) { completion(.success($0)) }
    #else
      completion(.success(true))
    #endif
  }

  func stopAudio(completion: @escaping (Result<Void, Error>) -> Void) {
    #if os(iOS)
      audioSession.stop { completion(.success(())) }
    #else
      completion(.success(()))
    #endif
  }

  func createView(connection: Int64, sessionId: String) throws -> Int64 {
    let library = try attached()
    let key = VideoStream.Key(connection: connection, sessionId: sessionId)
    let view = VideoView(
      stream: streams.stream(key, library: library),
      frameAvailable: { [displayGrid] in displayGrid.pictureArrived(for: $0) },
      sizeChanged: { [weak self] id, width, height in
        DispatchQueue.main.async {
          self?.events.onViewSize(
            viewId: id, width: Int64(width), height: Int64(height)
          ) { _ in }
        }
      })
    view.id = textures.register(view)
    lock.lock()
    views[view.id] = view
    lock.unlock()
    displayGrid.enter()
    view.stream.add(view)
    return view.id
  }

  func disposeView(viewId: Int64) throws {
    lock.lock()
    let view = views.removeValue(forKey: viewId)
    lock.unlock()
    if let view {
      streams.remove(view, from: view.stream.key)
      displayGrid.leave(viewId)
      textures.unregisterTexture(viewId)
    }
  }

  func startTrack(connection: Int64, trackId: String, settings: CaptureSettings) throws {
    let library = try attached()
    try stopCapture(connection: connection)
    let capture = ActiveCapture(
      connection: connection, requested: EncoderLimits(settings), screen: settings.screen,
      library: library)
    guard capture.start(trackId: trackId, shareAudio: settings.shareAudio) else {
      throw PigeonError(code: "track", message: "No local track \(trackId)", details: nil)
    }
    lock.lock()
    captures[connection] = capture
    lock.unlock()
  }

  func requestScreen(completion: @escaping (Result<Bool, Error>) -> Void) {
    #if os(iOS)
      deviceScreens.request { completion(.success($0)) }
    #else
      completion(.success(true))
    #endif
  }

  func startScreen(connection: Int64, settings: CaptureSettings) throws {
    #if os(iOS)
      let library = try attached()
      try stopCapture(connection: connection)
      let capture = ActiveCapture(
        connection: connection, requested: EncoderLimits(settings), screen: true,
        library: library)
      lock.lock()
      captures[connection] = capture
      lock.unlock()
      do {
        try deviceScreens.start(capture, shareAudio: settings.shareAudio) { [weak self] ended in
          DispatchQueue.main.async {
            self?.events.onCaptureEnded(connection: ended) { _ in }
          }
        }
      } catch {
        try stopCapture(connection: connection)
        throw error
      }
    #else
      throw PigeonError(
        code: "unsupported", message: "This platform shares a screen track", details: nil)
    #endif
  }

  func updateCapture(connection: Int64, settings: CaptureSettings) throws {
    capture(for: connection)?.request(EncoderLimits(settings))
  }

  func moveCapture(from: Int64, to: Int64) throws {
    lock.lock()
    defer { lock.unlock() }
    if let capture = captures.removeValue(forKey: from) {
      captures[to] = capture
      capture.move(to: to)
    }
  }

  func stopCapture(connection: Int64) throws {
    lock.lock()
    let capture = captures.removeValue(forKey: connection)
    lock.unlock()
    capture?.stop()
    #if os(iOS)
      deviceScreens.stopped(capture)
    #endif
  }

  func snapshotTrack(
    trackId: String, maxLongEdge: Int64,
    completion: @escaping (Result<VideoSnapshot?, Error>) -> Void
  ) {
    trackSnapshot?.cancel()
    trackSnapshot = TrackSnapshot(trackId: trackId, maxLongEdge: Int(maxLongEdge)) {
      [weak self] finished, snapshot in
      if let self, self.trackSnapshot === finished {
        self.trackSnapshot = nil
      }
      completion(.success(snapshot))
    }
    if trackSnapshot == nil {
      completion(.success(nil))
    }
  }

  func snapshotScreen(
    connection: Int64, maxLongEdge: Int64,
    completion: @escaping (Result<VideoSnapshot?, Error>) -> Void
  ) {
    let picture = capture(for: connection)?.picture
    DispatchQueue.global(qos: .utility).async {
      let snapshot = picture.flatMap { VideoSnapshot($0, maxLongEdge: Int(maxLongEdge)) }
      DispatchQueue.main.async {
        completion(.success(snapshot))
      }
    }
  }

  private func attached() throws -> EngineLibrary {
    guard let library else {
      throw PigeonError(code: "engine", message: "The voice engine is not attached", details: nil)
    }
    return library
  }

  private func capture(for connection: Int64) -> ActiveCapture? {
    lock.lock()
    defer { lock.unlock() }
    return captures[connection]
  }
}

extension FluxerVoiceNativePlugin: EngineLibraryDelegate {
  func engineLibrary(_ library: EngineLibrary, received frame: RemoteFrame) {
    streams.receive(frame)
  }

  func engineLibrary(_ library: EngineLibrary, changed control: LayerControl) {
    capture(for: control.connection)?.apply(control)
  }
}

extension EncoderLimits {
  init(_ settings: CaptureSettings) {
    self.init(
      maxLongEdge: Int(settings.maxLongEdge),
      maxPixels: 0,
      maxFramerate: Int(settings.maxFramerate),
      bitrate: Int(settings.bitrate))
  }
}
