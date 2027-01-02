#if os(iOS) && canImport(ScreenCaptureKit)
  import ScreenCaptureKit
  import WebRTC

  @available(iOS 27.0, *)
  final class DeviceScreen: NSObject, CaptureSource {
    private let filter: SCContentFilter
    private let shareAudio: Bool
    private let converter: SharedAudioConverter
    private let output: (CapturedImage) -> Void
    private let ended: () -> Void
    private let pictures = DispatchQueue(
      label: "com.fluxer.voice.device-screen", qos: .userInitiated)
    private let sound = DispatchQueue(
      label: "com.fluxer.voice.device-audio", qos: .userInitiated)
    private let rotator = PixelRotator()
    private let conversion = NSLock()
    private let lock = NSLock()
    private var stream: SCStream?
    private var finished = false

    init(
      filter: SCContentFilter, shareAudio: Bool,
      output: @escaping (CapturedImage) -> Void,
      audio: @escaping (UnsafePointer<Float>, Int) -> Void,
      ended: @escaping () -> Void
    ) {
      self.filter = filter
      self.shareAudio = shareAudio
      self.output = output
      self.ended = ended
      converter = SharedAudioConverter(output: audio)
    }

    func start() throws {
      let configuration = SCStreamConfiguration()
      configuration.capturesAudio = shareAudio
      configuration.excludesCurrentProcessAudio = true
      configuration.sampleRate = Int(SharedAudioConverter.sampleRate)
      configuration.channelCount = SharedAudioConverter.channels
      let next = SCStream(filter: filter, configuration: configuration, delegate: self)
      try next.addStreamOutput(self, type: .screen, sampleHandlerQueue: pictures)
      if shareAudio {
        try next.addStreamOutput(self, type: .audio, sampleHandlerQueue: sound)
      }
      stream = next
      next.startCapture { [weak self] error in
        if error != nil {
          self?.end()
        } else if self?.isFinished ?? true {
          next.stopCapture(completionHandler: nil)
        }
      }
    }

    func stop() {
      if finish() {
        stream?.stopCapture(completionHandler: nil)
      }
      stream = nil
    }

    private func end() {
      if finish() {
        ended()
      }
    }

    private func finish() -> Bool {
      lock.lock()
      defer { lock.unlock() }
      let first = !finished
      finished = true
      return first
    }

    private var isFinished: Bool {
      lock.lock()
      defer { lock.unlock() }
      return finished
    }
  }

  @available(iOS 27.0, *)
  extension DeviceScreen: SCStreamDelegate {
    func stream(_ stream: SCStream, didStopWithError error: any Error) {
      end()
    }
  }

  @available(iOS 27.0, *)
  extension DeviceScreen: SCStreamOutput {
    func stream(
      _ stream: SCStream, didOutputSampleBuffer sampleBuffer: CMSampleBuffer,
      of type: SCStreamOutputType
    ) {
      guard !isFinished else {
        return
      }
      switch type {
      case .screen: show(sampleBuffer)
      case .audio: converter.convert(sampleBuffer)
      default: break
      }
    }

    private func show(_ sample: CMSampleBuffer) {
      guard let image = sample.imageBuffer else {
        return
      }
      let rotation = Self.rotation(of: sample)
      let time = CMTimeConvertScale(
        sample.presentationTimeStamp, timescale: 1_000_000, method: .default)
      output(
        CapturedImage(micros: UInt64(max(0, time.value))) { [rotator, conversion] in
          conversion.lock()
          defer { conversion.unlock() }
          return rotator.upright(image, rotation: rotation)
        })
    }

    private static func rotation(of sample: CMSampleBuffer) -> RTCVideoRotation {
      let attachments =
        CMSampleBufferGetSampleAttachmentsArray(sample, createIfNecessary: false)
        as? [[SCStreamFrameInfo: Any]]
      let orientation = (attachments?.first?[.videoOrientation] as? NSNumber)
        .flatMap { CGImagePropertyOrientation(rawValue: $0.uint32Value) }
      switch orientation {
      case .left: return ._90
      case .down: return ._180
      case .right: return ._270
      default: return ._0
      }
    }
  }
#endif
