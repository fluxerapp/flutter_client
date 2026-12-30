import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/noise_suppression_labels.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

import '../../../../helpers/test_l10n.dart';

void main() {
  tearDown(() => debugSetFluxerAppleOs(value: null));

  VoiceSettingsState chosen(NoiseSuppressionBackend? backend) =>
      VoiceSettingsState(
        voiceProcessingMode: VoiceProcessingMode.custom,
        noiseSuppressionBackend: backend,
      );

  group('engineNoiseSuppression', () {
    test('the system filters by default on Apple devices only', () {
      for (final (bool apple, EngineNoiseSuppression expected)
          in <(bool, EngineNoiseSuppression)>[
            (true, EngineNoiseSuppression.system),
            (false, EngineNoiseSuppression.rnnoise),
          ]) {
        debugSetFluxerAppleOs(value: apple);
        expect(engineNoiseSuppression(const VoiceSettingsState()), expected);
        expect(engineNoiseSuppression(chosen(null)), expected);
        expect(
          NoiseSuppressionBackend.available.contains(
            NoiseSuppressionBackend.apple,
          ),
          apple,
        );
      }
    });

    test('a chosen filter is what the engine runs', () {
      for (final (NoiseSuppressionBackend backend, String expected)
          in <(NoiseSuppressionBackend, String)>[
            (NoiseSuppressionBackend.none, 'off'),
            (NoiseSuppressionBackend.gate, 'rnnoise'),
            (NoiseSuppressionBackend.standard, 'rnnoise'),
            (NoiseSuppressionBackend.rnnoise, 'rnnoise'),
            (NoiseSuppressionBackend.apple, 'system'),
          ]) {
        expect(engineNoiseSuppression(chosen(backend)).name, expected);
      }
    });

    test('direct input filters nothing', () {
      expect(
        engineNoiseSuppression(
          const VoiceSettingsState(
            voiceProcessingMode: VoiceProcessingMode.studio,
          ),
        ),
        EngineNoiseSuppression.off,
      );
    });
  });

  test('says when the Apple filter cannot run', () {
    String? message(VoiceSettingsState settings) =>
        noiseSuppressionFallbackMessage(
          testL10n,
          settings: settings,
          unavailableBackends: const <NoiseSuppressionBackend>{},
        );
    final VoiceSettingsState apple = chosen(NoiseSuppressionBackend.apple);
    expect(message(apple), isNull);
    expect(
      message(apple.copyWith(echoCancellation: false)),
      testL10n.audioAndVideoNoiseSuppressionAppleNeedsEcho,
    );
  });

  group('resolveVoiceProcessing', () {
    test('focused voice defaults to RNNoise without platform NS', () {
      final ResolvedVoiceProcessing result = resolveVoiceProcessing(
        settings: const VoiceSettingsState(
          noiseSuppressionBackend: NoiseSuppressionBackend.none,
          echoCancellation: false,
        ),
      );
      expect(result.backend, NoiseSuppressionBackend.rnnoise);
      expect(result.noiseSuppression, isFalse);
      expect(result.echoCancellation, isTrue);
      expect(result.autoGainControl, isTrue);
    });

    test('focused voice honours the auto gain setting', () {
      final ResolvedVoiceProcessing result = resolveVoiceProcessing(
        settings: const VoiceSettingsState(autoGainControl: false),
      );
      expect(result.autoGainControl, isFalse);
    });

    test('focused voice falls back to platform NS', () {
      final ResolvedVoiceProcessing result = resolveVoiceProcessing(
        settings: const VoiceSettingsState(),
        unavailableBackends: NoiseSuppressionBackend.native,
      );
      expect(result.backend, NoiseSuppressionBackend.standard);
      expect(result.noiseSuppression, isTrue);
    });

    test('direct input disables everything', () {
      final ResolvedVoiceProcessing result = resolveVoiceProcessing(
        settings: const VoiceSettingsState(
          voiceProcessingMode: VoiceProcessingMode.studio,
        ),
        unavailableBackends: NoiseSuppressionBackend.native,
      );
      expect(result.backend, NoiseSuppressionBackend.none);
      expect(result.echoCancellation, isFalse);
      expect(result.noiseSuppression, isFalse);
      expect(result.autoGainControl, isFalse);
    });

    test('custom uses the selected backend and keeps auto gain', () {
      for (final NoiseSuppressionBackend backend
          in NoiseSuppressionBackend.values) {
        final ResolvedVoiceProcessing result = resolveVoiceProcessing(
          settings: VoiceSettingsState(
            voiceProcessingMode: VoiceProcessingMode.custom,
            noiseSuppressionBackend: backend,
          ),
        );
        expect(result.backend, backend.inWebRtc);
        expect(
          result.noiseSuppression,
          backend == NoiseSuppressionBackend.standard,
        );
        expect(result.autoGainControl, isTrue);
      }
    });

    test('custom none never falls back', () {
      final ResolvedVoiceProcessing result = resolveVoiceProcessing(
        settings: const VoiceSettingsState(
          voiceProcessingMode: VoiceProcessingMode.custom,
          noiseSuppressionBackend: NoiseSuppressionBackend.none,
        ),
        unavailableBackends: NoiseSuppressionBackend.native,
      );
      expect(result.backend, NoiseSuppressionBackend.none);
    });
  });

  group('voiceCaptureRestartRequired', () {
    bool restarts(VoiceSettingsState previous, VoiceSettingsState next) {
      return voiceCaptureRestartRequired(
        previousSettings: previous,
        previous: resolveVoiceProcessing(settings: previous),
        nextSettings: next,
        next: resolveVoiceProcessing(settings: next),
      );
    }

    const VoiceSettingsState custom = VoiceSettingsState(
      voiceProcessingMode: VoiceProcessingMode.custom,
    );

    test('native backends switch live', () {
      for (final NoiseSuppressionBackend backend in <NoiseSuppressionBackend>[
        NoiseSuppressionBackend.none,
        NoiseSuppressionBackend.gate,
        NoiseSuppressionBackend.rnnoise,
      ]) {
        expect(
          restarts(custom, custom.copyWith(noiseSuppressionBackend: backend)),
          isFalse,
        );
      }
    });

    test('focused voice to custom with the same options stays live', () {
      expect(restarts(const VoiceSettingsState(), custom), isFalse);
    });

    test('platform NS, echo, gain, device and direct input restart', () {
      expect(
        restarts(
          custom,
          custom.copyWith(
            noiseSuppressionBackend: NoiseSuppressionBackend.standard,
          ),
        ),
        isTrue,
      );
      expect(
        restarts(custom, custom.copyWith(echoCancellation: false)),
        isTrue,
      );
      expect(restarts(custom, custom.copyWith(autoGainControl: false)), isTrue);
      expect(restarts(custom, custom.copyWith(inputDeviceId: 'usb')), isTrue);
      const VoiceSettingsState raw = VoiceSettingsState(
        voiceProcessingMode: VoiceProcessingMode.custom,
        noiseSuppressionBackend: NoiseSuppressionBackend.none,
        echoCancellation: false,
        autoGainControl: false,
      );
      expect(
        restarts(
          raw,
          raw.copyWith(voiceProcessingMode: VoiceProcessingMode.studio),
        ),
        isTrue,
      );
    });

    test('a backend that failed to start restarts capture', () {
      const VoiceSettingsState settings = VoiceSettingsState();
      expect(
        voiceCaptureRestartRequired(
          previousSettings: settings,
          previous: resolveVoiceProcessing(settings: settings),
          nextSettings: settings,
          next: resolveVoiceProcessing(
            settings: settings,
            unavailableBackends: NoiseSuppressionBackend.native,
          ),
        ),
        isTrue,
      );
    });
  });
}
