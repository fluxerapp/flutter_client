import 'package:flutter/foundation.dart';

const int kDefaultMicrophoneBitrate = 64000;

enum EngineNoiseSuppression { off, rnnoise, system }

enum EngineInputChannels {
  first('first'),
  second('second'),
  firstTwo('first_two');

  const EngineInputChannels(this.wireName);

  final String wireName;
}

@immutable
class MicrophoneProcessing {
  const MicrophoneProcessing({
    this.echoCancellation = true,
    this.noiseSuppression = EngineNoiseSuppression.rnnoise,
    this.autoGain = true,
    this.stereo = false,
    this.systemEffects = false,
  });

  final bool echoCancellation;
  final EngineNoiseSuppression noiseSuppression;
  final bool autoGain;
  final bool stereo;
  final bool systemEffects;

  bool get isActive =>
      echoCancellation ||
      autoGain ||
      noiseSuppression != EngineNoiseSuppression.off;

  @override
  bool operator ==(Object other) =>
      other is MicrophoneProcessing &&
      other.echoCancellation == echoCancellation &&
      other.noiseSuppression == noiseSuppression &&
      other.autoGain == autoGain &&
      other.stereo == stereo &&
      other.systemEffects == systemEffects;

  @override
  int get hashCode => Object.hash(
    echoCancellation,
    noiseSuppression,
    autoGain,
    stereo,
    systemEffects,
  );
}

@immutable
class MicrophoneState {
  const MicrophoneState({
    this.open = false,
    this.muted = true,
    this.detectsMutedSpeech = false,
    this.manualGate = false,
    this.gateOpen = true,
    this.priority = false,
    this.activityThreshold,
    this.processing = const MicrophoneProcessing(),
    this.gain = 1,
    this.bitrate = kDefaultMicrophoneBitrate,
  });

  final bool open;
  final bool muted;
  final bool detectsMutedSpeech;
  final bool manualGate;
  final bool gateOpen;
  final bool priority;
  final int? activityThreshold;
  final MicrophoneProcessing processing;
  final double gain;
  final int bitrate;

  MicrophoneState copyWith({
    bool? open,
    bool? muted,
    bool? detectsMutedSpeech,
    MicrophoneProcessing? processing,
    double? gain,
    int? bitrate,
  }) {
    return MicrophoneState(
      open: open ?? this.open,
      muted: muted ?? this.muted,
      detectsMutedSpeech: detectsMutedSpeech ?? this.detectsMutedSpeech,
      manualGate: manualGate,
      gateOpen: gateOpen,
      priority: priority,
      activityThreshold: activityThreshold,
      processing: processing ?? this.processing,
      gain: gain ?? this.gain,
      bitrate: bitrate ?? this.bitrate,
    );
  }

  MicrophoneState withGate({
    required bool open,
    required bool manual,
    required bool priority,
    required int? activityThreshold,
  }) {
    return MicrophoneState(
      open: this.open,
      muted: muted,
      detectsMutedSpeech: detectsMutedSpeech,
      manualGate: manual,
      gateOpen: open,
      priority: priority,
      activityThreshold: activityThreshold,
      processing: processing,
      gain: gain,
      bitrate: bitrate,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'enabled': open,
    'muted': muted,
    'detects_muted_speech': detectsMutedSpeech,
    'push_to_talk': manualGate || !gateOpen,
    'push_to_talk_held': gateOpen,
    'priority': priority,
    'activity_threshold': activityThreshold,
    'music': !processing.isActive,
    'echo_cancellation': processing.echoCancellation,
    'auto_gain': processing.autoGain,
    'noise_suppression': processing.noiseSuppression.name,
    'stereo': processing.stereo,
    'system_effects': processing.systemEffects,
    'gain': gain,
    'bitrate': bitrate,
  };

  @override
  bool operator ==(Object other) =>
      other is MicrophoneState &&
      other.open == open &&
      other.muted == muted &&
      other.detectsMutedSpeech == detectsMutedSpeech &&
      other.manualGate == manualGate &&
      other.gateOpen == gateOpen &&
      other.priority == priority &&
      other.activityThreshold == activityThreshold &&
      other.processing == processing &&
      other.gain == gain &&
      other.bitrate == bitrate;

  @override
  int get hashCode => Object.hash(
    open,
    muted,
    detectsMutedSpeech,
    manualGate,
    gateOpen,
    priority,
    activityThreshold,
    processing,
    gain,
    bitrate,
  );
}
