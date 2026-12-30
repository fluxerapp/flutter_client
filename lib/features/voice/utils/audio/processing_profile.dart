import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class ResolvedVoiceProcessing {
  const ResolvedVoiceProcessing({
    required this.backend,
    required this.echoCancellation,
    required this.autoGainControl,
  });

  final NoiseSuppressionBackend backend;
  final bool echoCancellation;
  final bool autoGainControl;

  bool get noiseSuppression => backend == NoiseSuppressionBackend.standard;
}

NoiseSuppressionBackend requestedNoiseSuppressionBackend(
  VoiceSettingsState settings,
) {
  return switch (settings.voiceProcessingMode) {
    VoiceProcessingMode.studio => NoiseSuppressionBackend.none,
    VoiceProcessingMode.voice => NoiseSuppressionBackend.recommended,
    VoiceProcessingMode.custom => selectedNoiseSuppressionBackend(settings),
  };
}

NoiseSuppressionBackend selectedNoiseSuppressionBackend(
  VoiceSettingsState settings,
) => settings.noiseSuppressionBackend ?? NoiseSuppressionBackend.recommended;

VoiceEngineCapture engineCapture(VoiceSettingsState settings) => (
  noiseSuppression: engineNoiseSuppression(settings),
  inputChannels: settings.activeInputChannels,
  stereo:
      settings.stereoMicrophone &&
      isFluxerDesktopOs &&
      supportsStereoMicrophone(settings),
  systemEffects:
      settings.usesSystemEffects &&
      defaultTargetPlatform == TargetPlatform.windows,
);

bool supportsStereoMicrophone(VoiceSettingsState settings) {
  final ResolvedVoiceProcessing processing = resolveVoiceProcessing(
    settings: settings,
  );
  return !processing.echoCancellation && !processing.autoGainControl;
}

EngineNoiseSuppression engineNoiseSuppression(VoiceSettingsState settings) {
  return switch (requestedNoiseSuppressionBackend(settings).inEngine) {
    NoiseSuppressionBackend.none => EngineNoiseSuppression.off,
    NoiseSuppressionBackend.gate ||
    NoiseSuppressionBackend.standard ||
    NoiseSuppressionBackend.rnnoise => EngineNoiseSuppression.rnnoise,
    NoiseSuppressionBackend.apple => EngineNoiseSuppression.system,
  };
}

ResolvedVoiceProcessing resolveVoiceProcessing({
  required VoiceSettingsState settings,
  Set<NoiseSuppressionBackend> unavailableBackends =
      const <NoiseSuppressionBackend>{},
}) {
  final NoiseSuppressionBackend requested = requestedNoiseSuppressionBackend(
    settings,
  ).inWebRtc;
  final NoiseSuppressionBackend backend =
      unavailableBackends.contains(requested)
      ? NoiseSuppressionBackend.standard
      : requested;
  return switch (settings.voiceProcessingMode) {
    VoiceProcessingMode.studio => const ResolvedVoiceProcessing(
      backend: NoiseSuppressionBackend.none,
      echoCancellation: false,
      autoGainControl: false,
    ),
    VoiceProcessingMode.custom => ResolvedVoiceProcessing(
      backend: backend,
      echoCancellation: settings.echoCancellation,
      autoGainControl: settings.autoGainControl,
    ),
    VoiceProcessingMode.voice => ResolvedVoiceProcessing(
      backend: backend,
      echoCancellation: true,
      autoGainControl: settings.autoGainControl,
    ),
  };
}

bool voiceProcessingActive({
  required VoiceProcessingMode mode,
  required NoiseSuppressionBackend backend,
}) {
  return mode == VoiceProcessingMode.voice ||
      (mode == VoiceProcessingMode.custom &&
          backend != NoiseSuppressionBackend.none);
}

bool voiceCaptureRestartRequired({
  required VoiceSettingsState previousSettings,
  required ResolvedVoiceProcessing previous,
  required VoiceSettingsState nextSettings,
  required ResolvedVoiceProcessing next,
}) {
  bool isStudio(VoiceSettingsState settings) =>
      settings.voiceProcessingMode == VoiceProcessingMode.studio;
  return previousSettings.inputDeviceId != nextSettings.inputDeviceId ||
      isStudio(previousSettings) != isStudio(nextSettings) ||
      previous.echoCancellation != next.echoCancellation ||
      previous.noiseSuppression != next.noiseSuppression ||
      previous.autoGainControl != next.autoGainControl;
}
