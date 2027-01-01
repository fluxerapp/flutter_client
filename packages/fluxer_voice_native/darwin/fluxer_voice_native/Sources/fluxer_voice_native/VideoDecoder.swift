import CoreVideo
import Foundation

final class VideoDecoder {
  enum Failure: Equatable {
    case needsKeyframe
    case codecUnusable
  }

  private static let hardwareFailuresMax = 2
  private static let failuresMax = 3

  private var decoder: FrameDecoder?
  private var codec: VideoCodec?
  private var withoutHardware: Set<VideoCodec> = []
  private var failures = 0

  func decode(
    _ frame: RemoteFrame, completion: @escaping (FrameDecoder, DecodeResult) -> Void
  ) -> Failure? {
    if codec != frame.codec {
      decoder = nil
      failures = 0
      codec = frame.codec
    }
    if decoder == nil {
      guard frame.keyframe else {
        return .needsKeyframe
      }
      decoder = open(frame.codec)
    }
    guard let decoder else {
      return .codecUnusable
    }
    decoder.decode(frame) { completion(decoder, $0) }
    return nil
  }

  func succeeded(_ current: FrameDecoder) {
    if current === decoder {
      failures = 0
    }
  }

  func failed(_ current: FrameDecoder) -> Failure? {
    guard current === decoder, let codec else {
      return nil
    }
    decoder = nil
    if AppActivity.shared.isInBackground {
      return .needsKeyframe
    }
    failures += 1
    if current.isHardware, failures >= Self.hardwareFailuresMax,
      SoftwareCodecs.shared?.decodes(codec) == true
    {
      withoutHardware.insert(codec)
      failures = 0
      return .needsKeyframe
    }
    return failures == Self.failuresMax ? .codecUnusable : .needsKeyframe
  }

  private func open(_ codec: VideoCodec) -> FrameDecoder? {
    if codec != .vp8, !withoutHardware.contains(codec), VideoToolboxDecoder.isSupported(codec) {
      return VideoToolboxDecoder(codec: codec)
    }
    return SoftwareDecoder(codec: codec)
  }
}
