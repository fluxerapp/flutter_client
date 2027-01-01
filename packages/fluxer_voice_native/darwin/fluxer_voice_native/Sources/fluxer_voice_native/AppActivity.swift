import Foundation

#if os(iOS)
  import UIKit
#endif

final class AppActivity {
  static let shared = AppActivity()

  private let lock = NSLock()
  private var background = false

  private init() {
    #if os(iOS)
      let center = NotificationCenter.default
      center.addObserver(
        self, selector: #selector(entered), name: UIApplication.didEnterBackgroundNotification,
        object: nil)
      center.addObserver(
        self, selector: #selector(left), name: UIApplication.willEnterForegroundNotification,
        object: nil)
    #endif
  }

  var isInBackground: Bool {
    lock.lock()
    defer { lock.unlock() }
    return background
  }

  @objc private func entered() {
    set(true)
  }

  @objc private func left() {
    set(false)
  }

  private func set(_ value: Bool) {
    lock.lock()
    background = value
    lock.unlock()
  }
}
