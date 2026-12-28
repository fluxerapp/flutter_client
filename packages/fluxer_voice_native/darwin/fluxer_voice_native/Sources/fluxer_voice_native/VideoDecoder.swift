import CoreMedia
import Foundation
import VideoToolbox

final class VideoDecoder {
  enum Failure: Error {
    case needsKeyframe
  }

  enum Output {
    case image(CVPixelBuffer)
    case dropped
    case failed(VTDecompressionSession)
  }

  private var session: VTDecompressionSession?
  private var format: CMVideoFormatDescription?
  private var parameters: [Data] = []

  deinit {
    reset()
  }

  func decode(_ frame: RemoteFrame, completion: @escaping (Output) -> Void) throws {
    let units = AnnexB.units(in: frame.data)
    if frame.keyframe {
      try configure(units: units, data: frame.data)
    }
    guard let session, let format else {
      throw Failure.needsKeyframe
    }
    let pictures = units.filter {
      let kind = AnnexB.kind(of: $0, in: frame.data)
      return kind != AnnexB.sequenceParameterSet && kind != AnnexB.pictureParameterSet
    }
    guard let sample = Self.sample(AnnexB.lengthPrefixed(pictures, in: frame.data), format: format)
    else {
      throw Failure.needsKeyframe
    }
    let submit = { (session: VTDecompressionSession) in
      VTDecompressionSessionDecodeFrame(
        session, sampleBuffer: sample,
        flags: [._EnableAsynchronousDecompression, ._1xRealTimePlayback], infoFlagsOut: nil
      ) { status, _, image, _, _ in
        completion(
          status == noErr ? image.map(Output.image) ?? .dropped : .failed(session))
      }
    }
    if submit(session) == noErr {
      return
    }
    reset()
    guard frame.keyframe else {
      throw Failure.needsKeyframe
    }
    try configure(units: units, data: frame.data)
    guard let next = self.session, submit(next) == noErr else {
      reset()
      throw Failure.needsKeyframe
    }
  }

  func discard(_ failed: VTDecompressionSession) -> Bool {
    guard failed === session else {
      return false
    }
    reset()
    return true
  }

  private func reset() {
    if let session {
      VTDecompressionSessionInvalidate(session)
    }
    session = nil
    parameters = []
  }

  private func configure(units: [Range<Data.Index>], data: Data) throws {
    let next = [AnnexB.sequenceParameterSet, AnnexB.pictureParameterSet].compactMap { wanted in
      units.first { AnnexB.kind(of: $0, in: data) == wanted }.map { Data(data[$0]) }
    }
    if next.count == 2, next != parameters || session == nil {
      reset()
      parameters = next
      format = Self.format(from: next)
      session = format.flatMap(Self.session)
    }
    if session == nil {
      throw Failure.needsKeyframe
    }
  }

  private static func format(from parameters: [Data]) -> CMVideoFormatDescription? {
    var format: CMVideoFormatDescription?
    parameters[0].withUnsafeBytes { (first: UnsafeRawBufferPointer) in
      parameters[1].withUnsafeBytes { (second: UnsafeRawBufferPointer) in
        guard let sps = first.bindMemory(to: UInt8.self).baseAddress,
          let pps = second.bindMemory(to: UInt8.self).baseAddress
        else {
          return
        }
        let sets = [sps, pps]
        let sizes = [first.count, second.count]
        CMVideoFormatDescriptionCreateFromH264ParameterSets(
          allocator: nil, parameterSetCount: 2, parameterSetPointers: sets,
          parameterSetSizes: sizes, nalUnitHeaderLength: 4, formatDescriptionOut: &format)
      }
    }
    return format
  }

  private static func session(format: CMVideoFormatDescription) -> VTDecompressionSession? {
    let attributes: [CFString: Any] = [
      kCVPixelBufferPixelFormatTypeKey: pixelFormat(for: format),
      kCVPixelBufferMetalCompatibilityKey: true,
      kCVPixelBufferIOSurfacePropertiesKey: [CFString: Any]()
    ]
    var session: VTDecompressionSession?
    VTDecompressionSessionCreate(
      allocator: nil, formatDescription: format, decoderSpecification: nil,
      imageBufferAttributes: attributes as CFDictionary, outputCallback: nil,
      decompressionSessionOut: &session)
    if let session {
      VTSessionSetProperty(
        session, key: kVTDecompressionPropertyKey_RealTime, value: kCFBooleanTrue)
    }
    return session
  }

  static func pixelFormat(for format: CMVideoFormatDescription) -> OSType {
    let matrix = CMFormatDescriptionGetExtension(
      format, extensionKey: kCMFormatDescriptionExtension_YCbCrMatrix)
    guard let matrix, CFEqual(matrix, kCMFormatDescriptionYCbCrMatrix_ITU_R_601_4) else {
      return kCVPixelFormatType_32BGRA
    }
    let fullRange = CMFormatDescriptionGetExtension(
      format, extensionKey: kCMFormatDescriptionExtension_FullRangeVideo)
    return fullRange as? Bool == true
      ? kCVPixelFormatType_420YpCbCr8BiPlanarFullRange
      : kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange
  }

  private static func sample(_ data: Data, format: CMFormatDescription) -> CMSampleBuffer? {
    guard !data.isEmpty else {
      return nil
    }
    var block: CMBlockBuffer?
    guard
      CMBlockBufferCreateWithMemoryBlock(
        allocator: nil, memoryBlock: nil, blockLength: data.count, blockAllocator: nil,
        customBlockSource: nil, offsetToData: 0, dataLength: data.count,
        flags: kCMBlockBufferAssureMemoryNowFlag, blockBufferOut: &block) == noErr,
      let block
    else {
      return nil
    }
    let copied = data.withUnsafeBytes { bytes in
      bytes.baseAddress.map {
        CMBlockBufferReplaceDataBytes(
          with: $0, blockBuffer: block, offsetIntoDestination: 0, dataLength: data.count)
      } ?? kCMBlockBufferBadCustomBlockSourceErr
    }
    guard copied == noErr else {
      return nil
    }
    var sample: CMSampleBuffer?
    var size = data.count
    CMSampleBufferCreateReady(
      allocator: nil, dataBuffer: block, formatDescription: format, sampleCount: 1,
      sampleTimingEntryCount: 0, sampleTimingArray: nil, sampleSizeEntryCount: 1,
      sampleSizeArray: &size, sampleBufferOut: &sample)
    return sample
  }
}
