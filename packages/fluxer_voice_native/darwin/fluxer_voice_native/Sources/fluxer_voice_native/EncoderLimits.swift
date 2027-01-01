import Foundation

struct EncoderLimits: Equatable {
  var maxLongEdge: Int
  var maxPixels: Int
  var maxFramerate: Int
  var bitrate: Int

  func size(
    for width: Int, _ height: Int, maxShortEdge: Int = 0, scale: Double = 1
  ) -> (width: Int, height: Int) {
    let pixels = Double(width * height)
    let edgeScale = { (limit: Int, edge: Int) in limit > 0 ? Double(limit) / Double(edge) : 1 }
    let pixelScale = maxPixels > 0 ? (Double(maxPixels) / pixels).squareRoot() : 1
    let fitted =
      min(
        1, edgeScale(maxLongEdge, max(width, height)), edgeScale(maxShortEdge, min(width, height)),
        pixelScale) * scale
    let even = { (value: Int) in max(16, Int(Double(value) * fitted) / 2 * 2) }
    return (even(width), even(height))
  }

  func limited(by granted: EncoderLimits) -> EncoderLimits {
    EncoderLimits(
      maxLongEdge: Self.lower(maxLongEdge, granted.maxLongEdge),
      maxPixels: Self.lower(maxPixels, granted.maxPixels),
      maxFramerate: Self.lower(maxFramerate, granted.maxFramerate),
      bitrate: Self.lower(bitrate, granted.bitrate))
  }

  private static func lower(_ wanted: Int, _ granted: Int) -> Int {
    wanted > 0 && granted > 0 ? min(wanted, granted) : max(wanted, granted)
  }
}
