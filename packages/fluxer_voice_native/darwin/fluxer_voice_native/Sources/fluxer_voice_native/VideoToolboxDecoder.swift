import CoreMedia
import Foundation
import VideoToolbox

final class VideoToolboxDecoder: FrameDecoder {
  let isHardware = true

  private let codec: VideoCodec
  private var session: VTDecompressionSession?
  private var format: CMVideoFormatDescription?
  private var parameters: [Data] = []

  init(codec: VideoCodec) {
    self.codec = codec
  }

  deinit {
    reset()
  }

  static func isSupported(_ codec: VideoCodec) -> Bool {
    if codec == .vp9 || codec == .av1 {
      registerSupplementalDecoder(codec)
    }
    return VTIsHardwareDecodeSupported(codec.type)
  }

  func decode(_ frame: RemoteFrame, completion: @escaping (DecodeResult) -> Void) {
    if frame.keyframe, !configure(for: frame.data) {
      completion(.failed)
      return
    }
    if submit(frame.data, completion: completion) {
      return
    }
    reset()
    if !frame.keyframe || !configure(for: frame.data)
      || !submit(frame.data, completion: completion)
    {
      reset()
      completion(.failed)
    }
  }

  private static func registerSupplementalDecoder(_ codec: VideoCodec) {
    #if os(macOS)
      VTRegisterSupplementalVideoDecoderIfAvailable(codec.type)
    #else
      if #available(iOS 26.2, *) {
        VTRegisterSupplementalVideoDecoderIfAvailable(codec.type)
      }
    #endif
  }

  private func submit(_ data: Data, completion: @escaping (DecodeResult) -> Void) -> Bool {
    guard let session, let format, let sample = Self.sample(payload(of: data), format: format)
    else {
      return false
    }
    return VTDecompressionSessionDecodeFrame(
      session, sampleBuffer: sample,
      flags: [._EnableAsynchronousDecompression, ._1xRealTimePlayback], infoFlagsOut: nil
    ) { status, _, image, _, _ in
      completion(status == noErr ? image.map(DecodeResult.image) ?? .dropped : .failed)
    } == noErr
  }

  private func payload(of data: Data) -> Data {
    switch codec {
    case .h264, .h265:
      let parameters = AnnexB.parameterKinds(for: codec)
      let pictures = AnnexB.units(in: data).filter {
        !parameters.contains(AnnexB.kind(of: $0, in: data, codec: codec))
      }
      return AnnexB.lengthPrefixed(pictures, in: data)
    case .av1:
      return Av1Header.sample(data)
    case .vp8, .vp9:
      return data
    }
  }

  private func reset() {
    if let session {
      VTDecompressionSessionInvalidate(session)
    }
    session = nil
    parameters = []
  }

  private func configure(for data: Data) -> Bool {
    let next: [Data]
    let makeFormat: () -> CMVideoFormatDescription?
    if codec.usesNalUnits {
      let units = AnnexB.units(in: data)
      let kinds = AnnexB.parameterKinds(for: codec)
      next = kinds.compactMap { wanted in
        units.first { AnnexB.kind(of: $0, in: data, codec: codec) == wanted }.map {
          Data(data[$0])
        }
      }
      guard next.count == kinds.count else {
        return session != nil
      }
      makeFormat = { [codec] in Self.format(from: next, codec: codec) }
    } else {
      guard let header = codec == .av1 ? Av1Header.parse(data) : Vp9Header.parse(data) else {
        return session != nil
      }
      next = [Data("\(header.width)x\(header.height)".utf8), header.atom.data]
      makeFormat = { [codec] in header.format(for: codec) }
    }
    if next != parameters || session == nil {
      reset()
      parameters = next
      format = makeFormat()
      session = format.flatMap(Self.session)
    }
    return session != nil
  }

  private static func format(
    from parameters: [Data], codec: VideoCodec
  ) -> CMVideoFormatDescription? {
    var format: CMVideoFormatDescription?
    let sets = parameters.map { NSData(data: $0) }
    let pointers = sets.map { $0.bytes.assumingMemoryBound(to: UInt8.self) }
    let sizes = sets.map(\.length)
    if codec == .h265 {
      CMVideoFormatDescriptionCreateFromHEVCParameterSets(
        allocator: nil, parameterSetCount: sets.count, parameterSetPointers: pointers,
        parameterSetSizes: sizes, nalUnitHeaderLength: 4, extensions: nil,
        formatDescriptionOut: &format)
    } else {
      CMVideoFormatDescriptionCreateFromH264ParameterSets(
        allocator: nil, parameterSetCount: sets.count, parameterSetPointers: pointers,
        parameterSetSizes: sizes, nalUnitHeaderLength: 4, formatDescriptionOut: &format)
    }
    return withExtendedLifetime(sets) { format }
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
      for key in [
        kVTDecompressionPropertyKey_RealTime, kVTDecompressionPropertyKey_MaximizePowerEfficiency
      ] {
        VTSessionSetProperty(session, key: key, value: kCFBooleanTrue)
      }
    }
    return session
  }

  private static func pixelFormat(for format: CMVideoFormatDescription) -> OSType {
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
