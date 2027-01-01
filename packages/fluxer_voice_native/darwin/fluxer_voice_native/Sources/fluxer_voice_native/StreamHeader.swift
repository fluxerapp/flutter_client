import CoreMedia
import Foundation

struct StreamHeader {
  let width: Int
  let height: Int
  let atom: (name: String, data: Data)

  func format(for codec: VideoCodec) -> CMVideoFormatDescription? {
    var format: CMVideoFormatDescription?
    let extensions: [CFString: Any] = [
      kCMFormatDescriptionExtension_SampleDescriptionExtensionAtoms: [atom.name: atom.data]
    ]
    CMVideoFormatDescriptionCreate(
      allocator: nil, codecType: codec.type, width: Int32(width), height: Int32(height),
      extensions: extensions as CFDictionary, formatDescriptionOut: &format)
    return format
  }
}

enum Vp9Header {
  private static let syncCode = 0x498342
  private static let sRgb = 7

  static func parse(_ data: Data) -> StreamHeader? {
    var bits = BitReader(data)
    guard bits.bits(2) == 2, let low = bits.bits(1), let high = bits.bits(1),
      low + high * 2 == 0, bits.flag() == false, bits.flag() == false, bits.skip(2) != nil,
      bits.bits(24) == syncCode, let space = bits.bits(3), space != sRgb,
      let fullRange = bits.bits(1), let width = bits.bits(16), let height = bits.bits(16)
    else {
      return nil
    }
    let depthAndChroma = UInt8(8 << 4 | 1 << 1 | fullRange)
    let matrix: UInt8
    switch space {
    case 1, 3: matrix = 6
    case 2: matrix = 1
    case 4: matrix = 7
    case 5: matrix = 9
    default: matrix = 2
    }
    let atom = Data([1, 0, 0, 0, 0, 51, depthAndChroma, 2, 2, matrix, 0, 0])
    return StreamHeader(width: width + 1, height: height + 1, atom: ("vpcC", atom))
  }
}

enum Av1Header {
  private static let sequenceHeader: UInt8 = 1
  private static let temporalDelimiter: UInt8 = 2

  static func units(in data: Data) -> [(kind: UInt8, range: Range<Data.Index>, payload: Data.Index)] {
    var units: [(kind: UInt8, range: Range<Data.Index>, payload: Data.Index)] = []
    var index = data.startIndex
    while index < data.endIndex {
      let start = index
      let header = data[index]
      index += header & 0x04 != 0 ? 2 : 1
      var size = data.endIndex - index
      if header & 0x02 != 0 {
        guard let (value, length) = variableLength(data, at: index) else {
          return []
        }
        index += length
        size = value
      }
      guard size >= 0, index + size <= data.endIndex else {
        return []
      }
      units.append((header >> 3 & 0x0F, start..<index + size, index))
      index += size
    }
    return units
  }

  static func sample(_ data: Data) -> Data {
    let units = units(in: data)
    guard units.contains(where: { $0.kind == temporalDelimiter }) else {
      return data
    }
    return units.filter { $0.kind != temporalDelimiter }.reduce(into: Data()) {
      $0.append(data[$1.range])
    }
  }

  static func parse(_ data: Data) -> StreamHeader? {
    guard let unit = units(in: data).first(where: { $0.kind == sequenceHeader }) else {
      return nil
    }
    var bits = BitReader(data[unit.payload..<unit.range.upperBound])
    guard let profile = bits.bits(3), bits.skip(1) != nil, let reduced = bits.flag() else {
      return nil
    }
    var level = 0
    var tier = 0
    if reduced {
      guard let value = bits.bits(5) else {
        return nil
      }
      level = value
    } else {
      guard let points = operatingPoints(&bits) else {
        return nil
      }
      (level, tier) = points
    }
    guard let widthBits = bits.bits(4), let heightBits = bits.bits(4),
      let width = bits.bits(widthBits + 1), let height = bits.bits(heightBits + 1)
    else {
      return nil
    }
    let chroma: UInt8 = 0b1100
    var atom = Data([
      0x81, UInt8(profile << 5 | level), UInt8(tier << 7) | chroma, 0
    ])
    atom.append(data[unit.range])
    return StreamHeader(width: width + 1, height: height + 1, atom: ("av1C", atom))
  }

  private static func operatingPoints(_ bits: inout BitReader) -> (level: Int, tier: Int)? {
    guard let hasTiming = bits.flag() else {
      return nil
    }
    var decoderModel = false
    var delayBits = 0
    if hasTiming {
      guard bits.skip(64) != nil, let equal = bits.flag() else {
        return nil
      }
      if equal, bits.unsignedVariable() == nil {
        return nil
      }
      guard let hasModel = bits.flag() else {
        return nil
      }
      decoderModel = hasModel
      if hasModel {
        guard let length = bits.bits(5), bits.skip(42) != nil else {
          return nil
        }
        delayBits = length + 1
      }
    }
    guard let hasDelay = bits.flag(), let count = bits.bits(5) else {
      return nil
    }
    var first: (level: Int, tier: Int)?
    for _ in 0...count {
      guard bits.skip(12) != nil, let level = bits.bits(5) else {
        return nil
      }
      var tier = 0
      if level > 7 {
        guard let value = bits.bits(1) else {
          return nil
        }
        tier = value
      }
      if decoderModel {
        guard let present = bits.flag() else {
          return nil
        }
        if present, bits.skip(delayBits * 2 + 1) == nil {
          return nil
        }
      }
      if hasDelay {
        guard let present = bits.flag() else {
          return nil
        }
        if present, bits.skip(4) == nil {
          return nil
        }
      }
      first = first ?? (level, tier)
    }
    return first
  }

  private static func variableLength(
    _ data: Data, at start: Data.Index
  ) -> (value: Int, length: Int)? {
    var value = 0
    for offset in 0..<8 {
      guard start + offset < data.endIndex else {
        return nil
      }
      let byte = data[start + offset]
      value |= Int(byte & 0x7F) << (offset * 7)
      if byte & 0x80 == 0 {
        return (value, offset + 1)
      }
    }
    return nil
  }
}
