import CoreVideo

final class PixelPool {
  private struct Shape: Equatable {
    let width: Int
    let height: Int
    let format: OSType
  }

  private var pool: CVPixelBufferPool?
  private var shape: Shape?

  func buffer(width: Int, height: Int, format: OSType) -> CVPixelBuffer? {
    let wanted = Shape(width: width, height: height, format: format)
    if pool == nil || shape != wanted {
      let attributes: [CFString: Any] = [
        kCVPixelBufferPixelFormatTypeKey: format,
        kCVPixelBufferWidthKey: width,
        kCVPixelBufferHeightKey: height,
        kCVPixelBufferIOSurfacePropertiesKey: [CFString: Any]()
      ]
      pool = nil
      CVPixelBufferPoolCreate(nil, nil, attributes as CFDictionary, &pool)
      shape = wanted
    }
    guard let pool else {
      return nil
    }
    var buffer: CVPixelBuffer?
    CVPixelBufferPoolCreatePixelBuffer(nil, pool, &buffer)
    return buffer
  }
}
