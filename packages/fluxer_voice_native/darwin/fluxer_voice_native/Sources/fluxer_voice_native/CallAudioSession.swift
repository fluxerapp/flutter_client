#if os(iOS)
  import AVFAudio
  import WebRTC

  final class CallAudioSession: NSObject, RTCAudioSessionDelegate {
    private static let retryInterval: TimeInterval = 2
    private static let bufferDuration: TimeInterval = 0.02

    private let session = RTCAudioSession.sharedInstance()
    private let queue = DispatchQueue(label: "com.fluxer.voice.call-audio", qos: .userInitiated)
    private let changed: (Bool) -> Void
    private var speaker = true
    private var running = false
    private var activated = false
    private var retry: DispatchWorkItem?

    init(changed: @escaping (Bool) -> Void) {
      self.changed = changed
    }

    func start(speaker: Bool, completion: @escaping (Bool) -> Void) {
      queue.async { [self] in
        self.speaker = speaker
        if !running {
          running = true
          session.add(self)
        }
        configure()
        let active = activate()
        DispatchQueue.main.async {
          completion(active)
        }
      }
    }

    func stop(completion: @escaping () -> Void) {
      queue.async { [self] in
        if running {
          running = false
          retry?.cancel()
          retry = nil
          session.remove(self)
          deactivate()
        }
        DispatchQueue.main.async(execute: completion)
      }
    }

    private func configure() {
      session.lockForConfiguration()
      defer { session.unlockForConfiguration() }
      try? session.setCategory(
        .playAndRecord,
        mode: speaker ? .videoChat : .voiceChat,
        options: speaker
          ? [.allowBluetoothHFP, .allowBluetoothA2DP, .defaultToSpeaker]
          : [.allowBluetoothHFP, .allowBluetoothA2DP])
      try? session.setPreferredIOBufferDuration(Self.bufferDuration)
    }

    private func activate() -> Bool {
      retry?.cancel()
      retry = nil
      if session.useManualAudio {
        return session.isAudioEnabled
      }
      session.lockForConfiguration()
      defer { session.unlockForConfiguration() }
      do {
        if !activated {
          try session.setActive(true)
          activated = true
        } else if !session.isActive {
          try session.session.setActive(true)
        }
        return true
      } catch {
        retryLater()
        return false
      }
    }

    private func deactivate() {
      guard activated else {
        return
      }
      activated = false
      session.lockForConfiguration()
      defer { session.unlockForConfiguration() }
      let stray = !session.useManualAudio && !session.isActive
      try? session.setActive(false)
      if stray {
        try? session.session.setActive(false, options: .notifyOthersOnDeactivation)
      }
    }

    private func retryLater() {
      let work = DispatchWorkItem { [weak self] in
        self?.update { $0.activate() }
      }
      retry = work
      queue.asyncAfter(deadline: .now() + Self.retryInterval, execute: work)
    }

    private func update(_ active: @escaping (CallAudioSession) -> Bool) {
      queue.async { [self] in
        guard running else {
          return
        }
        let result = active(self)
        DispatchQueue.main.async { [self] in
          changed(result)
        }
      }
    }

    func audioSessionDidBeginInterruption(_ session: RTCAudioSession) {
      update { _ in false }
    }

    func audioSessionDidEndInterruption(
      _ session: RTCAudioSession, shouldResumeSession: Bool
    ) {
      update { $0.activate() }
    }

    func audioSessionMediaServerTerminated(_ session: RTCAudioSession) {
      update { _ in false }
    }

    func audioSessionMediaServerReset(_ session: RTCAudioSession) {
      update {
        $0.configure()
        return $0.activate()
      }
    }

    func audioSession(
      _ session: RTCAudioSession, didChangeCanPlayOrRecord canPlayOrRecord: Bool
    ) {
      update { canPlayOrRecord && $0.activate() }
    }
  }
#endif
