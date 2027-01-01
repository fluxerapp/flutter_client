import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String noiseSuppressionBackendLabel(
  FluxerLocalizations l10n,
  NoiseSuppressionBackend backend,
) {
  return switch (backend) {
    NoiseSuppressionBackend.none => l10n.audioAndVideoNoiseSuppressionNoneLabel,
    NoiseSuppressionBackend.standard => 'WebRTC',
    NoiseSuppressionBackend.gate => l10n.audioAndVideoNoiseSuppressionGateLabel,
    NoiseSuppressionBackend.rnnoise => 'RNNoise',
    NoiseSuppressionBackend.apple => 'Apple',
  };
}

String noiseSuppressionBackendDescription(
  FluxerLocalizations l10n,
  NoiseSuppressionBackend backend,
) {
  return switch (backend) {
    NoiseSuppressionBackend.none =>
      l10n.audioAndVideoNoiseSuppressionNoneDescription,
    NoiseSuppressionBackend.standard =>
      l10n.audioAndVideoNoiseSuppressionStandardDescription,
    NoiseSuppressionBackend.gate =>
      l10n.audioAndVideoNoiseSuppressionGateDescription,
    NoiseSuppressionBackend.rnnoise
        when NoiseSuppressionBackend.recommended == backend =>
      l10n.audioAndVideoNoiseSuppressionRnnoiseDescription,
    NoiseSuppressionBackend.rnnoise =>
      l10n.audioAndVideoNoiseSuppressionRnnoiseAlternativeDescription,
    NoiseSuppressionBackend.apple =>
      l10n.audioAndVideoNoiseSuppressionAppleDescription,
  };
}

String? noiseSuppressionFallbackMessage(
  FluxerLocalizations l10n, {
  required VoiceSettingsState settings,
  required Set<NoiseSuppressionBackend> unavailableBackends,
  bool inEngine = false,
  bool systemReducesNoise = false,
}) {
  if (inEngine && engineCapture(settings).stereo) {
    return l10n.audioAndVideoNoiseSuppressionStereo;
  }
  final NoiseSuppressionBackend requested = requestedNoiseSuppressionBackend(
    settings,
  );
  if (requested == NoiseSuppressionBackend.apple &&
      !resolveVoiceProcessing(settings: settings).echoCancellation) {
    return l10n.audioAndVideoNoiseSuppressionAppleNeedsEcho;
  }
  if (inEngine) {
    return systemReducesNoise && requested != NoiseSuppressionBackend.none
        ? l10n.audioAndVideoNoiseSuppressionWindowsActive
        : null;
  }
  final NoiseSuppressionBackend effective = resolveVoiceProcessing(
    settings: settings,
    unavailableBackends: unavailableBackends,
  ).backend;
  if (requested.inWebRtc == effective) {
    return null;
  }
  return l10n.audioAndVideoNoiseSuppressionFallback(
    noiseSuppressionBackendLabel(l10n, requested.inWebRtc),
    noiseSuppressionBackendLabel(l10n, effective),
  );
}

String voiceAudioProcessingTooltip(
  FluxerLocalizations l10n, {
  required VoiceProcessingMode mode,
  required NoiseSuppressionBackend backend,
}) {
  return switch (mode) {
    VoiceProcessingMode.studio => l10n.voiceAudioProcessingDirectInput,
    VoiceProcessingMode.voice => l10n.voiceAudioProcessingFocusedVoice,
    VoiceProcessingMode.custom when backend.isEnhanced =>
      l10n.voiceAudioProcessingCustomEnhanced,
    VoiceProcessingMode.custom when backend == NoiseSuppressionBackend.none =>
      l10n.voiceAudioProcessingCustomNoSuppression,
    VoiceProcessingMode.custom => l10n.voiceAudioProcessingCustom,
  };
}

String voiceAudioProcessingDetail(
  FluxerLocalizations l10n, {
  required VoiceProcessingMode mode,
  required NoiseSuppressionBackend backend,
}) => switch (mode) {
  VoiceProcessingMode.studio => l10n.voiceDetailsProcessingRaw,
  VoiceProcessingMode.voice => l10n.voiceDetailsProcessingFocused,
  VoiceProcessingMode.custom when backend.isEnhanced =>
    l10n.voiceDetailsProcessingEnhanced,
  VoiceProcessingMode.custom when backend == NoiseSuppressionBackend.none =>
    l10n.voiceDetailsProcessingNone,
  VoiceProcessingMode.custom => l10n.voiceDetailsProcessingStandard,
};
