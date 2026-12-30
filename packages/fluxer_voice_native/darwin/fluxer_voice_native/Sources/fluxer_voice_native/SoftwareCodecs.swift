import CoreVideo
import Darwin
import Foundation

enum EngineSymbols {
  static func find<T>(_ name: String, as type: T.Type) -> T? {
    guard let address = dlsym(UnsafeMutableRawPointer(bitPattern: -2), name) else {
      return nil
    }
    return unsafeBitCast(address, to: type)
  }
}

struct SoftwareCodecs {
  struct Decoded {
    var width: UInt32 = 0
    var height: UInt32 = 0
    var matrix: UInt32 = 0
    var fullRange: UInt32 = 0
  }

  struct Encoded {
    var data: UnsafePointer<UInt8>?
    var length = 0
    var keyframe: UInt32 = 0
    var temporalId: UInt32 = 0
    var temporalLayers: UInt32 = 0
  }

  typealias OpenDecoder = @convention(c) (UInt8) -> OpaquePointer?
  typealias Decode = @convention(c) (
    OpaquePointer, UnsafePointer<UInt8>?, Int, UnsafeMutableRawPointer
  ) -> Int32
  typealias CopyPicture = @convention(c) (
    OpaquePointer, UnsafeMutablePointer<UInt8>, Int, UnsafeMutablePointer<UInt8>, Int
  ) -> Bool
  typealias Close = @convention(c) (OpaquePointer) -> Void
  typealias OpenEncoder = @convention(c) (UInt32, UInt32, UInt32, UInt32, Bool) -> OpaquePointer?
  typealias SetBitrate = @convention(c) (OpaquePointer, UInt32) -> Void
  typealias Encode = @convention(c) (
    OpaquePointer, UnsafePointer<UInt8>, Int, UnsafePointer<UInt8>, Int, Int, UInt64, Bool,
    UnsafeMutableRawPointer
  ) -> Int32

  let openDecoder: OpenDecoder
  let decode: Decode
  let copyPicture: CopyPicture
  let closeDecoder: Close
  let openEncoder: OpenEncoder
  let setBitrate: SetBitrate
  let encode: Encode
  let closeEncoder: Close

  static let shared = SoftwareCodecs()

  private init?() {
    guard
      let openDecoder = EngineSymbols.find("fluxer_voice_decoder_open", as: OpenDecoder.self),
      let decode = EngineSymbols.find("fluxer_voice_decoder_decode", as: Decode.self),
      let copyPicture = EngineSymbols.find("fluxer_voice_decoder_copy", as: CopyPicture.self),
      let closeDecoder = EngineSymbols.find("fluxer_voice_decoder_close", as: Close.self),
      let openEncoder = EngineSymbols.find("fluxer_voice_encoder_open", as: OpenEncoder.self),
      let setBitrate = EngineSymbols.find("fluxer_voice_encoder_set_bitrate", as: SetBitrate.self),
      let encode = EngineSymbols.find("fluxer_voice_encoder_encode", as: Encode.self),
      let closeEncoder = EngineSymbols.find("fluxer_voice_encoder_close", as: Close.self)
    else {
      return nil
    }
    self.openDecoder = openDecoder
    self.decode = decode
    self.copyPicture = copyPicture
    self.closeDecoder = closeDecoder
    self.openEncoder = openEncoder
    self.setBitrate = setBitrate
    self.encode = encode
    self.closeEncoder = closeEncoder
  }

  func decodes(_ codec: VideoCodec) -> Bool {
    guard let decoder = openDecoder(codec.rawValue) else {
      return false
    }
    closeDecoder(decoder)
    return true
  }
}
