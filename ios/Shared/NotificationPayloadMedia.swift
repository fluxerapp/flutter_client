
import Foundation

enum NotificationPayloadMedia {
  private static let pictureMaxWidth = 720

  static func resolveImageUrl(from userInfo: [AnyHashable: Any]) -> URL? {
    if isMediaDisabled(in: userInfo) {
      return nil
    }
    if let nested = userInfo["data"] as? [AnyHashable: Any] {
      if isMediaDisabled(in: nested) {
        return nil
      }
      if let url = imageUrl(in: nested) {
        return pictureNotificationURL(url)
      }
    }
    return imageUrl(in: userInfo).map(pictureNotificationURL)
  }

  static func pictureNotificationURL(_ url: URL) -> URL {
    guard isMediaServerPicture(url), url.pathExtension.lowercased() != "gif",
      var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
    else {
      return url
    }
    let replaced: Set<String> = ["width", "height", "format", "fmt", "animated"]
    var items = (components.queryItems ?? []).filter { !replaced.contains($0.name.lowercased()) }
    items.append(URLQueryItem(name: "width", value: "\(pictureMaxWidth)"))
    items.append(URLQueryItem(name: "format", value: "png"))
    items.append(URLQueryItem(name: "animated", value: "false"))
    components.queryItems = items
    return components.url ?? url
  }

  private static func isMediaServerPicture(_ url: URL) -> Bool {
    let parts = url.path.split(separator: "/")
    if parts.contains("external") {
      return true
    }
    guard let index = parts.firstIndex(of: "attachments"), index + 3 < parts.count else {
      return false
    }
    return parts[(index + 1)...(index + 2)].allSatisfy { UInt64($0) != nil }
  }

  static func resolveAvatarUrl(from userInfo: [AnyHashable: Any]) -> URL? {
    if let nested = userInfo["data"] as? [AnyHashable: Any],
      let url = avatarUrl(in: nested)
    {
      return pngNotificationURL(url)
    }
    return avatarUrl(in: userInfo).map(pngNotificationURL)
  }

  static func pngNotificationURL(_ url: URL) -> URL {
    guard var components = URLComponents(url: url, resolvingAgainstBaseURL: false) else {
      return url
    }
    var items = (components.queryItems ?? []).filter { item in
      let name = item.name.lowercased()
      return name != "format" && name != "fmt" && name != "animated"
    }
    items.append(URLQueryItem(name: "format", value: "png"))
    items.append(URLQueryItem(name: "animated", value: "false"))
    if !items.contains(where: { $0.name.lowercased() == "size" }) {
      items.append(URLQueryItem(name: "size", value: "160"))
    }
    components.queryItems = items
    return components.url ?? url
  }

  static func isMediaDisabled(in payload: [AnyHashable: Any]) -> Bool {
    if let hasMedia = payload["has_media"] as? Bool, !hasMedia {
      return true
    }
    if let hasMedia = payload["has_media"] as? NSNumber, !hasMedia.boolValue {
      return true
    }
    if let hasMediaString = payload["has_media"] as? String {
      let normalized = hasMediaString.lowercased()
      if normalized == "false" || normalized == "0" {
        return true
      }
    }
    return false
  }

  private static func avatarUrl(in payload: [AnyHashable: Any]) -> URL? {
    for key in ["author_avatar_url", "icon"] {
      guard let raw = payload[key] as? String else {
        continue
      }
      let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
      guard let url = URL(string: trimmed), let scheme = url.scheme?.lowercased() else {
        continue
      }
      if scheme == "https" || scheme == "http" {
        return url
      }
    }
    return nil
  }

  private static func imageUrl(in payload: [AnyHashable: Any]) -> URL? {
    for key in ["image_url", "image"] {
      guard let raw = payload[key] as? String else {
        continue
      }
      let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
      guard !trimmed.isEmpty else {
        continue
      }
      guard let url = URL(string: trimmed), let scheme = url.scheme?.lowercased() else {
        continue
      }
      if scheme == "https" || scheme == "http" {
        return url
      }
    }
    return nil
  }
}
