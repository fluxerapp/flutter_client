import AVFoundation

#if os(iOS)
  import Flutter
#else
  import FlutterMacOS
#endif

final class MicrophoneModes: NSObject, MicrophoneModeHostApi {
  private static let activeMode = "activeMicrophoneMode"

  private let events: MicrophoneModeFlutterApi
  private let device = AVCaptureDevice.self as AnyObject
  private var watching = false

  init(messenger: FlutterBinaryMessenger) {
    events = MicrophoneModeFlutterApi(binaryMessenger: messenger)
    super.init()
    MicrophoneModeHostApiSetup.setUp(binaryMessenger: messenger, api: self)
  }

  deinit {
    unwatch()
  }

  func watch() -> MicrophoneMode {
    if !watching {
      watching = true
      device.addObserver(self, forKeyPath: Self.activeMode, options: [], context: nil)
    }
    return .active
  }

  func unwatch() {
    if watching {
      watching = false
      device.removeObserver(self, forKeyPath: Self.activeMode)
    }
  }

  func showPicker() {
    AVCaptureDevice.showSystemUserInterface(.microphoneModes)
  }

  override func observeValue(
    forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey: Any]?,
    context: UnsafeMutableRawPointer?
  ) {
    DispatchQueue.main.async { [weak self] in
      guard let self, self.watching else {
        return
      }
      self.events.onChanged(mode: .active) { _ in }
    }
  }
}

extension MicrophoneMode {
  fileprivate static var active: MicrophoneMode {
    switch AVCaptureDevice.activeMicrophoneMode {
    case .wideSpectrum: return .wideSpectrum
    case .voiceIsolation: return .voiceIsolation
    default: return .standard
    }
  }
}
