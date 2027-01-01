import AVFoundation
import Foundation

protocol SharedAudio: AnyObject {
  func start()
  func stop()
}

final class SharedAudioConverter {
  static let sampleRate = 48_000.0
  static let channels = 2

  private let output: (UnsafePointer<Float>, Int) -> Void
  private let format = AVAudioFormat(
    commonFormat: .pcmFormatFloat32, sampleRate: sampleRate, channels: 2, interleaved: true)
  private var converter: AVAudioConverter?

  init(output: @escaping (UnsafePointer<Float>, Int) -> Void) {
    self.output = output
  }

  func convert(_ sample: CMSampleBuffer) {
    guard CMSampleBufferDataIsReady(sample),
      let description = CMSampleBufferGetFormatDescription(sample)
    else {
      return
    }
    let source = AVAudioFormat(cmAudioFormatDescription: description)
    let frames = AVAudioFrameCount(CMSampleBufferGetNumSamples(sample))
    guard frames > 0, let input = AVAudioPCMBuffer(pcmFormat: source, frameCapacity: frames) else {
      return
    }
    input.frameLength = frames
    guard
      CMSampleBufferCopyPCMDataIntoAudioBufferList(
        sample, at: 0, frameCount: Int32(frames), into: input.mutableAudioBufferList) == noErr
    else {
      return
    }
    convert(input)
  }

  func convert(_ input: AVAudioPCMBuffer) {
    guard let format else {
      return
    }
    let source = input.format
    if converter?.inputFormat != source {
      converter = AVAudioConverter(from: source, to: format)
    }
    let ratio = format.sampleRate / source.sampleRate
    let capacity = AVAudioFrameCount((Double(input.frameLength) * ratio).rounded(.up)) + 32
    guard let converter,
      let converted = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: capacity)
    else {
      return
    }
    var supplied = false
    let status = converter.convert(to: converted, error: nil) { _, state in
      if supplied {
        state.pointee = .noDataNow
        return nil
      }
      supplied = true
      state.pointee = .haveData
      return input
    }
    if status != .error, converted.frameLength > 0, let samples = converted.floatChannelData?[0] {
      output(samples, Int(converted.frameLength))
    }
  }
}
