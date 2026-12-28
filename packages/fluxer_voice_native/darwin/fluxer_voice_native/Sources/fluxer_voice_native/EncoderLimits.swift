import Foundation

struct EncoderLimits: Equatable {
  var maxLongEdge: Int
  var maxPixels: Int
  var maxFramerate: Int
  var bitrate: Int

  func size(for width: Int, _ height: Int) -> (width: Int, height: Int) {
    let longEdge = Double(max(width, height))
    let pixels = Double(width * height)
    let edgeScale = maxLongEdge > 0 ? Double(maxLongEdge) / longEdge : 1
    let pixelScale = maxPixels > 0 ? (Double(maxPixels) / pixels).squareRoot() : 1
    let scale = min(1, edgeScale, pixelScale)
    let even = { (value: Int) in max(2, Int(Double(value) * scale) / 2 * 2) }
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
