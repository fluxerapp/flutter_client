import CoreMedia
import Foundation
import VideoToolbox

final class VideoToolboxEncoder: FrameEncoder {
  private static let baseLayerFraction = 0.5
  private static let colourProperties = [
    (kVTCompressionPropertyKey_YCbCrMatrix, kCVImageBufferYCbCrMatrixKey),
    (kVTCompressionPropertyKey_ColorPrimaries, kCVImageBufferColorPrimariesKey),
    (kVTCompressionPropertyKey_TransferFunction, kCVImageBufferTransferFunctionKey)
  ]

  let isHardware = true

  private let codec: VideoCodec
  private let session: VTCompressionSession
  private let layered: Bool

  init?(format: EncoderFormat, bitrate: Int, colours: CVPixelBuffer) {
    guard
      let session = Self.session(
        format,
        specification: [kVTVideoEncoderSpecification_EnableLowLatencyRateControl: true])
        ?? Self.session(format, specification: [:])
    else {
      return nil
    }
    self.session = session
    codec = format.codec
    let set = { (key: CFString, value: CFTypeRef) in
      VTSessionSetProperty(session, key: key, value: value) == noErr
    }
    _ = set(kVTCompressionPropertyKey_RealTime, kCFBooleanTrue)
    _ = set(kVTCompressionPropertyKey_MaximizePowerEfficiency, kCFBooleanTrue)
    _ = set(kVTCompressionPropertyKey_AllowFrameReordering, kCFBooleanFalse)
    _ = set(
      kVTCompressionPropertyKey_ProfileLevel,
      codec == .h265
        ? kVTProfileLevel_HEVC_Main_AutoLevel : kVTProfileLevel_H264_ConstrainedHigh_AutoLevel)
    _ = set(kVTCompressionPropertyKey_MaxKeyFrameInterval, 3_600 as CFNumber)
    _ = set(kVTCompressionPropertyKey_ExpectedFrameRate, format.framerate as CFNumber)
    for (property, attachment) in Self.colourProperties {
      if let value = CVBufferCopyAttachment(colours, attachment, nil) {
        _ = set(property, value)
      }
    }
    layered =
      codec == .h264
      && set(
        kVTCompressionPropertyKey_BaseLayerFrameRateFraction, Self.baseLayerFraction as CFNumber)
    setBitrate(bitrate)
    VTCompressionSessionPrepareToEncodeFrames(session)
  }

  deinit {
    VTCompressionSessionInvalidate(session)
  }

  static func isSupported(_ codec: VideoCodec) -> Bool {
    let format = EncoderFormat(
      codec: codec, width: 1_280, height: 720, framerate: 30, screen: false)
    var specification: [CFString: Any] = [:]
    if #available(iOS 17.4, *) {
      specification[kVTVideoEncoderSpecification_RequireHardwareAcceleratedVideoEncoder] = true
    }
    guard codec.usesNalUnits, let session = session(format, specification: specification) else {
      return false
    }
    VTCompressionSessionInvalidate(session)
    return true
  }

  func setBitrate(_ bitrate: Int) {
    if bitrate > 0 {
      VTSessionSetProperty(
        session, key: kVTCompressionPropertyKey_AverageBitRate, value: bitrate as CFNumber)
    }
  }

  func encode(
    _ image: CVPixelBuffer, micros: UInt64, keyframe: Bool,
    completion: @escaping (EncodeResult) -> Void
  ) {
    let properties: [CFString: Any]? =
      keyframe ? [kVTEncodeFrameOptionKey_ForceKeyFrame: true] : nil
    let status = VTCompressionSessionEncodeFrame(
      session, imageBuffer: image,
      presentationTimeStamp: CMTime(value: CMTimeValue(micros), timescale: 1_000_000),
      duration: .invalid, frameProperties: properties as CFDictionary?, infoFlagsOut: nil
    ) { [codec, layered] status, _, sample in
      guard status == noErr else {
        completion(.failed)
        return
      }
      completion(
        sample.flatMap { Self.unit(from: $0, codec: codec, layered: layered) }
          .map(EncodeResult.unit) ?? .skipped)
    }
    if status != noErr {
      completion(.failed)
    }
  }

  func close() {
    VTCompressionSessionCompleteFrames(session, untilPresentationTimeStamp: .invalid)
    VTCompressionSessionInvalidate(session)
  }

  private static func session(
    _ format: EncoderFormat, specification: [CFString: Any]
  ) -> VTCompressionSession? {
    var session: VTCompressionSession?
    VTCompressionSessionCreate(
      allocator: nil, width: Int32(format.width), height: Int32(format.height),
      codecType: format.codec.type,
      encoderSpecification: specification as CFDictionary, imageBufferAttributes: nil,
      compressedDataAllocator: nil, outputCallback: nil, refcon: nil,
      compressionSessionOut: &session)
    return session
  }

  private static func unit(
    from sample: CMSampleBuffer, codec: VideoCodec, layered: Bool
  ) -> EncodedUnit? {
    let attachments =
      (CMSampleBufferGetSampleAttachmentsArray(sample, createIfNecessary: false)
        as? [[CFString: Any]])?.first
    let keyframe = !(attachments?[kCMSampleAttachmentKey_NotSync] as? Bool ?? false)
    let droppable = attachments?[kCMSampleAttachmentKey_IsDependedOnByOthers] as? Bool == false
    return AnnexB.encoded(from: sample, codec: codec, keyframe: keyframe).map {
      EncodedUnit(
        data: $0, keyframe: keyframe, temporalId: layered && droppable && !keyframe ? 1 : 0,
        temporalLayers: layered ? 2 : 1)
    }
  }
}
