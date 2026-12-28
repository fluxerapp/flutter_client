
import Foundation
import ImageIO
import UIKit
import UserNotifications

enum NotificationImageAttachment {
  static let maxDownloadBytes: Int64 = 5 * 1024 * 1024
  static let maxConvertiblePixels = 1024 * 1024
  static let messageImageIdentifier = "fluxer.message.image"
  static let emojiImageIdentifier = "fluxer.message.emoji"

  static func downloadImage(
    from url: URL,
    timeout: TimeInterval = 20,
    completion: @escaping (URL?) -> Void
  ) {
    var request = URLRequest(url: url)
    request.timeoutInterval = timeout
    let configuration = URLSessionConfiguration.ephemeral
    configuration.timeoutIntervalForRequest = timeout
    configuration.timeoutIntervalForResource = timeout + 5
    let download = NotificationImageDownload(maxBytes: maxDownloadBytes, completion: completion)
    let session = URLSession(configuration: configuration, delegate: download, delegateQueue: nil)
    session.downloadTask(with: request).resume()
    session.finishTasksAndInvalidate()
  }

  static func makeImageAttachment(
    fileURL: URL,
    identifier: String
  ) -> (attachment: UNNotificationAttachment?, filesToRemove: [URL]) {
    var filesToRemove: [URL] = [fileURL]
    let attachmentURL: URL
    if needsConversion(fileURL) {
      guard let convertedURL = normalizedAttachmentFileURL(fileURL) else {
        return (nil, filesToRemove)
      }
      attachmentURL = convertedURL
      filesToRemove.append(convertedURL)
    } else {
      attachmentURL = fileURL
    }
    let typeHint = typeHintIdentifier(for: attachmentURL)
    var options: [String: Any] = [:]
    if let typeHint {
      options[UNNotificationAttachmentOptionsTypeHintKey] = typeHint
    }
    let attachment = try? UNNotificationAttachment(
      identifier: identifier,
      url: attachmentURL,
      options: options.isEmpty ? nil : options
    )
    return (attachment, filesToRemove)
  }

  static func normalizedAttachmentFileURL(_ fileURL: URL) -> URL? {
    guard needsConversion(fileURL), let pixels = pixelCount(of: fileURL),
      pixels <= maxConvertiblePixels
    else {
      return nil
    }
    guard let data = try? Data(contentsOf: fileURL), let image = UIImage(data: data) else {
      return nil
    }
    guard let pngData = image.pngData() else {
      return nil
    }
    let destination = FileManager.default.temporaryDirectory
      .appendingPathComponent(UUID().uuidString + ".png")
    do {
      try pngData.write(to: destination, options: .atomic)
      return destination
    } catch {
      return nil
    }
  }

  private static func needsConversion(_ fileURL: URL) -> Bool {
    ["webp", "heic", "heif"].contains(fileURL.pathExtension.lowercased())
  }

  private static func pixelCount(of fileURL: URL) -> Int? {
    let options = [kCGImageSourceShouldCache: false] as CFDictionary
    guard let source = CGImageSourceCreateWithURL(fileURL as CFURL, options),
      let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, options) as? [CFString: Any],
      let width = properties[kCGImagePropertyPixelWidth] as? Int,
      let height = properties[kCGImagePropertyPixelHeight] as? Int
    else {
      return nil
    }
    return width * height
  }

  private static func typeHintIdentifier(for fileURL: URL) -> String? {
    switch fileURL.pathExtension.lowercased() {
    case "png":
      return "public.png"
    case "gif":
      return "public.gif"
    case "jpg", "jpeg":
      return "public.jpeg"
    default:
      return "public.png"
    }
  }

  fileprivate static func fileExtension(from url: URL, mimeType: String?, data: Data) -> String {
    if let mime = mimeType {
      if mime.contains("jpeg") || mime.contains("jpg") {
        return ".jpg"
      }
      if mime.contains("png") {
        return ".png"
      }
      if mime.contains("gif") {
        return ".gif"
      }
      if mime.contains("webp") {
        return ".webp"
      }
      if mime.contains("heic") || mime.contains("heif") {
        return ".heic"
      }
    }
    let pathExt = url.pathExtension.lowercased()
    let allowed = ["png", "jpg", "jpeg", "gif", "webp", "heic", "heif"]
    if allowed.contains(pathExt) {
      if pathExt == "jpeg" || pathExt == "jpg" {
        return ".jpg"
      }
      return ".\(pathExt)"
    }
    return sniffExtension(from: data) ?? ".jpg"
  }

  private static func sniffExtension(from data: Data) -> String? {
    guard !data.isEmpty else {
      return nil
    }
    let prefix = [UInt8](data.prefix(min(16, data.count)))
    if prefix.count >= 3, prefix[0] == 0xFF, prefix[1] == 0xD8, prefix[2] == 0xFF {
      return ".jpg"
    }
    if prefix.count >= 8, prefix[0] == 0x89, prefix[1] == 0x50, prefix[2] == 0x4E, prefix[3] == 0x47 {
      return ".png"
    }
    if prefix.count >= 6, prefix[0] == 0x47, prefix[1] == 0x49, prefix[2] == 0x46 {
      return ".gif"
    }
    if prefix.count >= 12 {
      let start = Data(prefix[0..<4])
      let webp = Data(prefix[8..<12])
      if String(data: start, encoding: .ascii) == "RIFF",
        String(data: webp, encoding: .ascii) == "WEBP"
      {
        return ".webp"
      }
    }
    return nil
  }
}

private final class NotificationImageDownload: NSObject, URLSessionDownloadDelegate {
  private let maxBytes: Int64
  private let completion: (URL?) -> Void
  private var file: URL?

  init(maxBytes: Int64, completion: @escaping (URL?) -> Void) {
    self.maxBytes = maxBytes
    self.completion = completion
  }

  func urlSession(
    _ session: URLSession,
    downloadTask: URLSessionDownloadTask,
    didWriteData bytesWritten: Int64,
    totalBytesWritten: Int64,
    totalBytesExpectedToWrite: Int64
  ) {
    if max(totalBytesWritten, totalBytesExpectedToWrite) > maxBytes {
      downloadTask.cancel()
    }
  }

  func urlSession(
    _ session: URLSession,
    downloadTask: URLSessionDownloadTask,
    didFinishDownloadingTo location: URL
  ) {
    let response = downloadTask.response as? HTTPURLResponse
    if let response, !(200..<300).contains(response.statusCode) {
      return
    }
    guard let url = downloadTask.originalRequest?.url,
      let size = try? location.resourceValues(forKeys: [.fileSizeKey]).fileSize,
      size > 0, Int64(size) <= maxBytes,
      let handle = try? FileHandle(forReadingFrom: location)
    else {
      return
    }
    let header = (try? handle.read(upToCount: 16)) ?? Data()
    try? handle.close()
    let mime = response?.value(forHTTPHeaderField: "Content-Type")?.lowercased()
    let ext = NotificationImageAttachment.fileExtension(from: url, mimeType: mime, data: header)
    let destination = FileManager.default.temporaryDirectory
      .appendingPathComponent(UUID().uuidString + ext)
    do {
      try FileManager.default.moveItem(at: location, to: destination)
      file = destination
    } catch {
      return
    }
  }

  func urlSession(
    _ session: URLSession,
    task: URLSessionTask,
    didCompleteWithError error: Error?
  ) {
    completion(error == nil ? file : nil)
  }
}
