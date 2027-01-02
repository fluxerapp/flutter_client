#if os(iOS)
  import Flutter

  #if canImport(ScreenCaptureKit)
    final class DeviceScreens: ScreenPickerHostApi {
      private weak var active: ActiveCapture?
      private lazy var picker: AnyObject? = {
        if #available(iOS 27.0, *) {
          return ScreenPicker()
        }
        return nil
      }()

      init(messenger: FlutterBinaryMessenger) {
        ScreenPickerHostApiSetup.setUp(binaryMessenger: messenger, api: self)
      }

      func isSupported() throws -> Bool {
        if #available(iOS 27.0, *) {
          return true
        }
        return false
      }

      func request(_ finished: @escaping (Bool) -> Void) {
        guard #available(iOS 27.0, *), let picker = picker as? ScreenPicker else {
          finished(true)
          return
        }
        picker.pick(finished)
      }

      func start(
        _ capture: ActiveCapture, shareAudio: Bool, ended: @escaping (Int64) -> Void
      ) throws {
        guard #available(iOS 27.0, *), let picker = picker as? ScreenPicker,
          let filter = picker.take()
        else {
          throw PigeonError(code: "consent", message: "No screen was picked", details: nil)
        }
        active = capture
        picker.activate()
        try capture.start(screen: filter, shareAudio: shareAudio, ended: ended)
      }

      func stopped(_ capture: ActiveCapture?) {
        guard let capture, capture === active else {
          return
        }
        active = nil
        if #available(iOS 27.0, *) {
          (picker as? ScreenPicker)?.captureStopped()
        }
      }

      func close() {
        active = nil
        if #available(iOS 27.0, *) {
          (picker as? ScreenPicker)?.close()
        }
      }
    }
  #else
    final class DeviceScreens: ScreenPickerHostApi {
      init(messenger: FlutterBinaryMessenger) {
        ScreenPickerHostApiSetup.setUp(binaryMessenger: messenger, api: self)
      }

      func isSupported() throws -> Bool {
        false
      }

      func request(_ finished: @escaping (Bool) -> Void) {
        finished(true)
      }

      func start(
        _ capture: ActiveCapture, shareAudio: Bool, ended: @escaping (Int64) -> Void
      ) throws {
        throw PigeonError(
          code: "unsupported", message: "This iOS version shares a broadcast", details: nil)
      }

      func stopped(_ capture: ActiveCapture?) {}

      func close() {}
    }
  #endif
#endif
