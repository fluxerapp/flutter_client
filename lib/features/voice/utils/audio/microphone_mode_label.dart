import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

String microphoneModeLabel(FluxerLocalizations l10n, MicrophoneMode mode) {
  return switch (mode) {
    MicrophoneMode.standard => l10n.voiceMicrophoneModeStandard,
    MicrophoneMode.voiceIsolation => l10n.voiceMicrophoneModeVoiceIsolation,
    MicrophoneMode.wideSpectrum => l10n.voiceMicrophoneModeWideSpectrum,
  };
}
