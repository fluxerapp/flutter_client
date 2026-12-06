import Foundation

enum HandoffLink {
  private static let maxURLLength = 2048

  static func webURL(path: String, instanceWebAppBase: String) -> URL? {
    guard path.hasPrefix("/"), !path.hasPrefix("//"),
      path.rangeOfCharacter(from: CharacterSet.urlPathAllowed.inverted) == nil
    else {
      return nil
    }
    guard
      let base = URLComponents(
        string: instanceWebAppBase.trimmingCharacters(in: .whitespacesAndNewlines)
      ),
      let scheme = base.scheme?.lowercased(),
      scheme == "https" || scheme == "http",
      let host = base.percentEncodedHost, !host.isEmpty,
      base.user == nil, base.password == nil
    else {
      return nil
    }
    let port = base.port.map { ":\($0)" } ?? ""
    var basePath = base.percentEncodedPath
    while basePath.hasSuffix("/") {
      basePath.removeLast()
    }
    let link = "\(scheme)://\(host)\(port)\(basePath)\(path)"
    guard link.count <= maxURLLength else {
      return nil
    }
    return URL(string: link)
  }
}
