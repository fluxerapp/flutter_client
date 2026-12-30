import 'package:flutter/foundation.dart';

const int kDefaultMicrophoneBitrate = 64000;

enum EngineNoiseSuppression { off, rnnoise, system }

@immutable
class MicrophoneProcessing {
  const MicrophoneProcessing({
    this.echoCancellation = true,
    this.noiseSuppression = EngineNoiseSuppression.rnnoise,
    this.autoGain = true,
  });

  final bool echoCancellation;
  final EngineNoiseSuppression noiseSuppression;
  final bool autoGain;

  bool get isActive =>
      echoCancellation ||
      autoGain ||
      noiseSuppression != EngineNoiseSuppression.off;

  @override
  bool operator ==(Object other) =>
      other is MicrophoneProcessing &&
      other.echoCancellation == echoCancellation &&
      other.noiseSuppression == noiseSuppression &&
      other.autoGain == autoGain;

  @override
  int get hashCode => Object.hash(echoCancellation, noiseSuppression, autoGain);
}

@immutable
class MicrophoneState {
  const MicrophoneState({
    this.open = false,
    this.muted = true,
    this.manualGate = false,
    this.gateOpen = true,
    this.processing = const MicrophoneProcessing(),
    this.gain = 1,
    this.bitrate = kDefaultMicrophoneBitrate,
  });

  final bool open;
  final bool muted;
  final bool manualGate;
  final bool gateOpen;
  final MicrophoneProcessing processing;
  final double gain;
  final int bitrate;

  MicrophoneState copyWith({
    bool? open,
    bool? muted,
    bool? manualGate,
    bool? gateOpen,
    MicrophoneProcessing? processing,
    double? gain,
    int? bitrate,
  }) {
    return MicrophoneState(
      open: open ?? this.open,
      muted: muted ?? this.muted,
      manualGate: manualGate ?? this.manualGate,
      gateOpen: gateOpen ?? this.gateOpen,
      processing: processing ?? this.processing,
      gain: gain ?? this.gain,
      bitrate: bitrate ?? this.bitrate,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'enabled': open,
    'muted': muted,
    'push_to_talk': manualGate || !gateOpen,
    'push_to_talk_held': gateOpen,
    'music': !processing.isActive,
    'echo_cancellation': processing.echoCancellation,
    'auto_gain': processing.autoGain,
    'noise_suppression': processing.noiseSuppression.name,
    'gain': gain,
    'bitrate': bitrate,
  };

  @override
  bool operator ==(Object other) =>
      other is MicrophoneState &&
      other.open == open &&
      other.muted == muted &&
      other.manualGate == manualGate &&
      other.gateOpen == gateOpen &&
      other.processing == processing &&
      other.gain == gain &&
      other.bitrate == bitrate;

  @override
  int get hashCode =>
      Object.hash(open, muted, manualGate, gateOpen, processing, gain, bitrate);
}
