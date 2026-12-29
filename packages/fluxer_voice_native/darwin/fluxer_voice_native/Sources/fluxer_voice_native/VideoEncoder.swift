import CoreMedia
import Foundation
import VideoToolbox

struct EncodedFrame {
  let data: Data
  let capturedMicros: UInt64
  let width: Int
  let height: Int
  let framerate: Int
  let keyframe: Bool
}

final class VideoEncoder {
  private struct Picture {
    let image: () -> CVPixelBuffer?
    let micros: UInt64
    let shownAt = DispatchTime.now()

    var microsNow: UInt64 {
      micros + (DispatchTime.now().uptimeNanoseconds - shownAt.uptimeNanoseconds) / 1_000
    }
  }

  private static let retryInterval: DispatchTimeInterval = .seconds(1)
  private static let repeatInterval: DispatchTimeInterval = .seconds(1)
  private static let colourProperties = [
    (kVTCompressionPropertyKey_YCbCrMatrix, kCVImageBufferYCbCrMatrixKey),
    (kVTCompressionPropertyKey_ColorPrimaries, kCVImageBufferColorPrimariesKey),
    (kVTCompressionPropertyKey_TransferFunction, kCVImageBufferTransferFunctionKey)
  ]

  private let output: (EncodedFrame) -> Void
  private let queue = DispatchQueue(label: "com.fluxer.voice.encoder", qos: .userInteractive)
  private var session: VTCompressionSession?
  private var size = (width: 0, height: 0)
  private var limits: EncoderLimits
  private var active = true
  private var keyframeWanted = true
  private var lastMicros: UInt64?
  private var retryAt = DispatchTime.now()
  private var pending = 0
  private var picture: Picture?
  private let repeatTimer: DispatchSourceTimer

  init(limits: EncoderLimits, output: @escaping (EncodedFrame) -> Void) {
    self.limits = limits
    self.output = output
    repeatTimer = DispatchSource.makeTimerSource(queue: queue)
    repeatTimer.setEventHandler { [weak self] in
      self?.repeatPicture()
    }
    repeatTimer.activate()
  }

  deinit {
    repeatTimer.cancel()
    if let session {
      VTCompressionSessionInvalidate(session)
    }
  }

  func apply(_ control: EncoderControl, requested: EncoderLimits) {
    queue.async { [self] in
      let next = requested.limited(by: control.limits)
      keyframeWanted = keyframeWanted || control.keyframe || (control.active && !active)
      active = control.active
      if next != limits {
        limits = next
        configureRates()
      }
      if keyframeWanted {
        repeatPicture()
      }
    }
  }

  func requestKeyframe() {
    queue.async { [self] in
      keyframeWanted = true
      repeatPicture()
    }
  }

  func encode(micros: UInt64, image: @escaping () -> CVPixelBuffer?) {
    queue.async { [self] in
      let next = Picture(image: image, micros: micros)
      picture = next
      if active, pending < 3, isDue(micros) {
        encode(next, micros: max(micros, lastMicros.map { $0 + 1 } ?? 0))
      }
    }
  }

  private func repeatPicture() {
    if active, pending == 0, let picture {
      encode(picture, micros: picture.microsNow)
    }
  }

  private func encode(_ picture: Picture, micros: UInt64) {
    repeatTimer.schedule(
      deadline: .now() + Self.repeatInterval, repeating: Self.repeatInterval)
    guard let image = picture.image() else {
      return
    }
    let wanted = limits.size(
      for: CVPixelBufferGetWidth(image), CVPixelBufferGetHeight(image))
    if session == nil || wanted != size {
      guard DispatchTime.now() >= retryAt else {
        return
      }
      open(wanted, colours: image)
    }
    guard let session else {
      retryAt = .now() + Self.retryInterval
      return
    }
    lastMicros = micros
    let forced = keyframeWanted
    let properties: [CFString: Any]? =
      forced ? [kVTEncodeFrameOptionKey_ForceKeyFrame: true] : nil
    keyframeWanted = false
    pending += 1
    let status = VTCompressionSessionEncodeFrame(
      session, imageBuffer: image,
      presentationTimeStamp: CMTime(value: CMTimeValue(micros), timescale: 1_000_000),
      duration: .invalid, frameProperties: properties as CFDictionary?, infoFlagsOut: nil
    ) { [weak self] status, info, sample in
      self?.finish(
        session, status: status, retry: forced || !info.contains(.frameDropped),
        sample: sample, micros: micros, size: wanted)
    }
    if status != noErr {
      pending -= 1
      close()
    }
  }

  private func isDue(_ micros: UInt64) -> Bool {
    guard let lastMicros, limits.maxFramerate > 0, micros > lastMicros else {
      return true
    }
    let interval = 1_000_000 / UInt64(limits.maxFramerate)
    return micros - lastMicros >= interval * 9 / 10
  }

  private func finish(
    _ session: VTCompressionSession, status: OSStatus, retry: Bool, sample: CMSampleBuffer?,
    micros: UInt64, size: (width: Int, height: Int)
  ) {
    let keyframe = sample.map(Self.isKeyframe) ?? false
    let data =
      status == noErr ? sample.flatMap { AnnexB.encoded(from: $0, keyframe: keyframe) } : nil
    queue.async { [self] in
      pending -= 1
      if status != noErr, session === self.session {
        close()
      }
      guard let data else {
        keyframeWanted = keyframeWanted || retry
        return
      }
      output(
        EncodedFrame(
          data: data, capturedMicros: micros, width: size.width, height: size.height,
          framerate: max(1, limits.maxFramerate), keyframe: keyframe))
    }
  }

  private func open(_ wanted: (width: Int, height: Int), colours: CVPixelBuffer) {
    close()
    guard
      let next = Self.session(wanted, lowLatency: true)
        ?? Self.session(wanted, lowLatency: false)
    else {
      return
    }
    session = next
    size = wanted
    keyframeWanted = true
    set(kVTCompressionPropertyKey_RealTime, kCFBooleanTrue)
    set(kVTCompressionPropertyKey_AllowFrameReordering, kCFBooleanFalse)
    set(
      kVTCompressionPropertyKey_ProfileLevel, kVTProfileLevel_H264_ConstrainedHigh_AutoLevel)
    set(kVTCompressionPropertyKey_MaxKeyFrameInterval, 3_600 as CFNumber)
    for (property, attachment) in Self.colourProperties {
      if let value = CVBufferCopyAttachment(colours, attachment, nil) {
        set(property, value)
      }
    }
    configureRates()
    VTCompressionSessionPrepareToEncodeFrames(next)
  }

  private static func session(
    _ size: (width: Int, height: Int), lowLatency: Bool
  ) -> VTCompressionSession? {
    var session: VTCompressionSession?
    VTCompressionSessionCreate(
      allocator: nil, width: Int32(size.width), height: Int32(size.height),
      codecType: kCMVideoCodecType_H264,
      encoderSpecification: [
        kVTVideoEncoderSpecification_EnableLowLatencyRateControl: lowLatency
      ] as CFDictionary,
      imageBufferAttributes: nil, compressedDataAllocator: nil, outputCallback: nil,
      refcon: nil, compressionSessionOut: &session)
    return session
  }

  private func configureRates() {
    if limits.bitrate > 0 {
      set(kVTCompressionPropertyKey_AverageBitRate, limits.bitrate as CFNumber)
    }
    if limits.maxFramerate > 0 {
      set(kVTCompressionPropertyKey_ExpectedFrameRate, limits.maxFramerate as CFNumber)
    }
  }

  private func set(_ key: CFString, _ value: CFTypeRef) {
    if let session {
      VTSessionSetProperty(session, key: key, value: value)
    }
  }

  private func close() {
    if let session {
      VTCompressionSessionCompleteFrames(session, untilPresentationTimeStamp: .invalid)
      VTCompressionSessionInvalidate(session)
    }
    session = nil
  }

  private static func isKeyframe(_ sample: CMSampleBuffer) -> Bool {
    guard
      let attachments = CMSampleBufferGetSampleAttachmentsArray(sample, createIfNecessary: false)
        as? [[CFString: Any]],
      let first = attachments.first
    else {
      return true
    }
    return !(first[kCMSampleAttachmentKey_NotSync] as? Bool ?? false)
  }
}
