import CoreMedia
import Foundation

enum AnnexB {
  static let startCode = Data([0, 0, 0, 1])

  private static let prefixBytes = MemoryLayout<UInt32>.size

  static func units(in data: Data) -> [Range<Data.Index>] {
    data.withUnsafeBytes { (bytes: UnsafeRawBufferPointer) in
      var starts: [(prefix: Int, start: Int)] = []
      var index = 0
      while index + 2 < bytes.count {
        if bytes[index + 2] > 1 {
          index += 3
        } else if bytes[index] == 0, bytes[index + 1] == 0, bytes[index + 2] == 1 {
          let prefix = index > 0 && bytes[index - 1] == 0 ? index - 1 : index
          starts.append((prefix, index + 3))
          index += 3
        } else {
          index += 1
        }
      }
      return starts.enumerated().compactMap { offset, unit in
        let end = offset + 1 < starts.count ? starts[offset + 1].prefix : bytes.count
        return unit.start < end
          ? data.startIndex + unit.start..<data.startIndex + end : nil
      }
    }
  }

  static func parameterKinds(for codec: VideoCodec) -> [UInt8] {
    codec == .h265 ? [32, 33, 34] : [7, 8]
  }

  static func kind(of unit: Range<Data.Index>, in data: Data, codec: VideoCodec) -> UInt8 {
    let header = data[unit.lowerBound]
    return codec == .h265 ? header >> 1 & 0x3F : header & 0x1F
  }

  static func lengthPrefixed(_ units: [Range<Data.Index>], in data: Data) -> Data {
    var output = Data(capacity: data.count + units.count * 4)
    for unit in units {
      withUnsafeBytes(of: UInt32(unit.count).bigEndian) { output.append(contentsOf: $0) }
      output.append(data[unit])
    }
    return output
  }

  static func encoded(from sample: CMSampleBuffer, codec: VideoCodec, keyframe: Bool) -> Data? {
    guard let block = CMSampleBufferGetDataBuffer(sample),
      let format = CMSampleBufferGetFormatDescription(sample)
    else {
      return nil
    }
    var output = Data()
    if keyframe {
      for index in parameterKinds(for: codec).indices {
        guard let parameters = parameterSet(index, of: format, codec: codec) else {
          return nil
        }
        output.append(startCode)
        output.append(parameters)
      }
    }
    var offset = output.count
    let length = CMBlockBufferGetDataLength(block)
    output.count += length
    let written = output.withUnsafeMutableBytes { bytes -> Bool in
      guard let start = bytes.baseAddress,
        CMBlockBufferCopyDataBytes(
          block, atOffset: 0, dataLength: length, destination: start + offset) == noErr
      else {
        return false
      }
      while offset < bytes.count {
        guard offset + prefixBytes <= bytes.count else {
          return false
        }
        let prefix = bytes.loadUnaligned(fromByteOffset: offset, as: UInt32.self)
        bytes.storeBytes(of: UInt32(1).bigEndian, toByteOffset: offset, as: UInt32.self)
        offset += prefixBytes + Int(UInt32(bigEndian: prefix))
      }
      return offset == bytes.count
    }
    return written ? output : nil
  }

  private static func parameterSet(
    _ index: Int, of format: CMFormatDescription, codec: VideoCodec
  ) -> Data? {
    var pointer: UnsafePointer<UInt8>?
    var size = 0
    let read =
      codec == .h265
      ? CMVideoFormatDescriptionGetHEVCParameterSetAtIndex
      : CMVideoFormatDescriptionGetH264ParameterSetAtIndex
    guard read(format, index, &pointer, &size, nil, nil) == noErr, let pointer else {
      return nil
    }
    return Data(bytes: pointer, count: size)
  }
}
