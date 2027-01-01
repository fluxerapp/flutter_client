import Foundation

struct BitReader {
  private let bytes: Data
  private var position = 0

  init(_ bytes: Data) {
    self.bytes = bytes
  }

  mutating func bits(_ count: Int) -> Int? {
    guard position + count <= bytes.count * 8 else {
      return nil
    }
    var value = 0
    for _ in 0..<count {
      let byte = bytes[bytes.startIndex + position / 8]
      value = value << 1 | Int(byte >> UInt8(7 - position % 8) & 1)
      position += 1
    }
    return value
  }

  mutating func flag() -> Bool? {
    bits(1).map { $0 == 1 }
  }

  mutating func skip(_ count: Int) -> Void? {
    bits(count).map { _ in }
  }

  mutating func unsignedVariable() -> Int? {
    var zeros = 0
    while let bit = bits(1), bit == 0 {
      zeros += 1
      if zeros > 32 {
        return nil
      }
    }
    return bits(zeros).map { $0 + (1 << zeros) - 1 }
  }
}
