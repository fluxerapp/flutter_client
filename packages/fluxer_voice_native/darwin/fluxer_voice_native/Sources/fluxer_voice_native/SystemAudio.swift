#if os(macOS)
  import CoreMedia
  import Foundation
  import ScreenCaptureKit

  @available(macOS 13.0, *)
  final class SystemAudio: NSObject, SharedAudio, SCStreamOutput {
    private let converter: SharedAudioConverter
    private let queue = DispatchQueue(label: "com.fluxer.voice.system-audio")
    private var stream: SCStream?
    private var stopped = false

    init(output: @escaping (UnsafePointer<Float>, Int) -> Void) {
      converter = SharedAudioConverter(output: output)
    }

    func start() {
      SCShareableContent.getExcludingDesktopWindows(false, onScreenWindowsOnly: true) {
        [self] content, _ in
        guard let display = content?.displays.first else {
          return
        }
        queue.async { [self] in
          open(display)
        }
      }
    }

    func stop() {
      queue.async { [self] in
        stopped = true
        stream?.stopCapture(completionHandler: nil)
        stream = nil
      }
    }

    func stream(
      _ stream: SCStream, didOutputSampleBuffer sampleBuffer: CMSampleBuffer,
      of type: SCStreamOutputType
    ) {
      if type == .audio {
        converter.convert(sampleBuffer)
      }
    }

    private func open(_ display: SCDisplay) {
      guard !stopped else {
        return
      }
      let configuration = SCStreamConfiguration()
      configuration.capturesAudio = true
      configuration.excludesCurrentProcessAudio = true
      configuration.sampleRate = Int(SharedAudioConverter.sampleRate)
      configuration.channelCount = SharedAudioConverter.channels
      configuration.width = 2
      configuration.height = 2
      configuration.minimumFrameInterval = CMTime(value: 1, timescale: 1)
      let next = SCStream(
        filter: SCContentFilter(display: display, excludingWindows: []),
        configuration: configuration, delegate: nil)
      do {
        try next.addStreamOutput(self, type: .audio, sampleHandlerQueue: queue)
      } catch {
        return
      }
      stream = next
      next.startCapture(completionHandler: nil)
    }
  }
#endif
