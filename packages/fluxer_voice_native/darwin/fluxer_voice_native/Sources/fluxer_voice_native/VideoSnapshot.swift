import CoreVideo
import Foundation
import WebRTC

#if os(iOS)
  import Flutter
#else
  import FlutterMacOS
#endif

extension VideoSnapshot {
  private static let readableFormats: Set<OSType> = [
    kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange,
    kCVPixelFormatType_420YpCbCr8BiPlanarFullRange,
    kCVPixelFormatType_32BGRA
  ]

  init?(_ image: CapturedImage, maxLongEdge: Int) {
    guard let pixels = image.pixels,
      Self.readableFormats.contains(CVPixelBufferGetPixelFormatType(pixels))
    else {
      return nil
    }
    self.init(
      RTCVideoFrame(
        buffer: RTCCVPixelBuffer(pixelBuffer: pixels), rotation: ._0,
        timeStampNs: Int64(image.micros) * 1_000),
      maxLongEdge: maxLongEdge)
  }

  init?(_ frame: RTCVideoFrame, maxLongEdge: Int) {
    let buffer = frame.buffer
    guard buffer.width > 0, buffer.height > 0 else {
      return nil
    }
    let limits = EncoderLimits(
      maxLongEdge: maxLongEdge, maxPixels: 0, maxFramerate: 0, bitrate: 0)
    let size = limits.size(for: Int(buffer.width), Int(buffer.height))
    let scaled = buffer.cropAndScale?(
      with: 0, offsetY: 0, cropWidth: buffer.width, cropHeight: buffer.height,
      scaleWidth: Int32(size.width), scaleHeight: Int32(size.height))
    let image = (scaled ?? buffer).toI420()
    let stride = Int(image.width) * 4
    var pixels = Data(count: stride * Int(image.height))
    pixels.withUnsafeMutableBytes { bytes in
      guard let output = bytes.bindMemory(to: UInt8.self).baseAddress else {
        return
      }
      RTCYUVHelper.i420(
        toABGR: image.dataY, srcStrideY: image.strideY,
        srcU: image.dataU, srcStrideU: image.strideU,
        srcV: image.dataV, srcStrideV: image.strideV,
        dstABGR: output, dstStrideABGR: Int32(stride),
        width: image.width, height: image.height)
    }
    self.init(
      width: Int64(image.width), height: Int64(image.height),
      rotation: Int64(frame.rotation.rawValue),
      pixels: FlutterStandardTypedData(bytes: pixels))
  }
}
