import Foundation

#if os(iOS)
  import UIKit
#elseif os(macOS)
  import AppKit
#endif

public enum FluxerHandoff {
  public static let activityType = "app.fluxer.handoff.location"

  static let pathKey = "path"
  static let instanceWebAppBaseKey = "instanceWebAppBase"

  public static func url(from userActivity: NSUserActivity) -> URL? {
    guard userActivity.activityType == activityType,
      let path = userActivity.userInfo?[pathKey] as? String,
      let instanceWebAppBase = userActivity.userInfo?[instanceWebAppBaseKey] as? String
    else {
      return nil
    }
    return HandoffLink.webURL(path: path, instanceWebAppBase: instanceWebAppBase)
  }
}

final class HandoffActivityPublisher {
  static let shared = HandoffActivityPublisher()

  private var activity: NSUserActivity?
  private var activeObserver: NSObjectProtocol?

  private init() {
    #if os(iOS)
      let didBecomeActive = UIApplication.didBecomeActiveNotification
    #elseif os(macOS)
      let didBecomeActive = NSApplication.didBecomeActiveNotification
    #endif
    activeObserver = NotificationCenter.default.addObserver(
      forName: didBecomeActive,
      object: nil,
      queue: .main
    ) { [weak self] _ in
      self?.activity?.becomeCurrent()
    }
  }

  func update(path: String?, instanceWebAppBase: String?) {
    activity?.invalidate()
    activity = nil
    guard let path, let instanceWebAppBase,
      let url = HandoffLink.webURL(path: path, instanceWebAppBase: instanceWebAppBase)
    else {
      return
    }
    let next = NSUserActivity(activityType: FluxerHandoff.activityType)
    next.isEligibleForHandoff = true
    next.userInfo = [
      FluxerHandoff.pathKey: path,
      FluxerHandoff.instanceWebAppBaseKey: instanceWebAppBase,
    ]
    next.requiredUserInfoKeys = [FluxerHandoff.pathKey, FluxerHandoff.instanceWebAppBaseKey]
    next.webpageURL = url
    activity = next
    next.becomeCurrent()
  }
}
