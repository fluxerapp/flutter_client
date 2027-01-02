#if os(iOS) && canImport(ScreenCaptureKit)
  import ScreenCaptureKit

  @available(iOS 27.0, *)
  final class ScreenPicker: NSObject {
    private static let timeout: DispatchTimeInterval = .seconds(60)

    private let picker = SCContentSharingPicker.shared
    private var open = false
    private var picked: SCContentFilter?
    private var finished: ((Bool) -> Void)?
    private var expiry: DispatchWorkItem?

    func pick(_ finished: @escaping (Bool) -> Void) {
      answer(nil)
      guard picker.isAvailable else {
        finished(false)
        return
      }
      self.finished = finished
      let expiry = DispatchWorkItem { [weak self] in
        self?.cancel()
      }
      self.expiry = expiry
      DispatchQueue.main.asyncAfter(deadline: .now() + Self.timeout, execute: expiry)
      activate()
      picker.present()
    }

    func take() -> SCContentFilter? {
      defer { picked = nil }
      return picked
    }

    func activate() {
      guard !open else {
        return
      }
      open = true
      picker.defaultConfiguration = SCContentSharingPickerConfiguration()
      picker.add(self)
      picker.isActive = true
    }

    func captureStopped() {
      if picked == nil, finished == nil {
        close()
      }
    }

    func close() {
      answer(nil)
      guard open else {
        return
      }
      open = false
      picker.isActive = false
      picker.remove(self)
    }

    private func answer(_ filter: SCContentFilter?) {
      expiry?.cancel()
      expiry = nil
      picked = filter
      let finished = finished
      self.finished = nil
      finished?(filter != nil)
    }

    private func cancel() {
      if finished != nil {
        close()
      }
    }
  }

  @available(iOS 27.0, *)
  extension ScreenPicker: SCContentSharingPickerObserver {
    func contentSharingPicker(
      _ picker: SCContentSharingPicker, didUpdateWith filter: SCContentFilter,
      for stream: SCStream?
    ) {
      DispatchQueue.main.async { [self] in
        if finished != nil {
          answer(filter)
        }
      }
    }

    func contentSharingPicker(_ picker: SCContentSharingPicker, didCancelFor stream: SCStream?) {
      DispatchQueue.main.async { [self] in
        cancel()
      }
    }

    func contentSharingPickerStartDidFailWithError(_ error: any Error) {
      DispatchQueue.main.async { [self] in
        cancel()
      }
    }
  }
#endif
