import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_cursor.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

void main() {
  test('the cursor of a screen share follows the kind of source', () {
    const ScreenShareSourceKind window = ScreenShareSourceKind.window;
    const ScreenShareSourceKind screen = ScreenShareSourceKind.screen;
    expect(ScreenShareCursor.automatic.isShownFor(window), isFalse);
    expect(ScreenShareCursor.automatic.isShownFor(screen), isTrue);
    expect(ScreenShareCursor.always.isShownFor(window), isTrue);
    expect(ScreenShareCursor.never.isShownFor(screen), isFalse);
  });

  test('the cursor and software encoder choices are saved', () {
    final VoiceSettingsState saved = VoiceSettingsState.fromJson(
      const VoiceSettingsState(
        screenShareCursor: ScreenShareCursor.never,
        warnAboutSoftwareEncoder: false,
      ).toJson(),
    );
    expect(saved.screenShareCursor, ScreenShareCursor.never);
    expect(saved.warnAboutSoftwareEncoder, isFalse);
    final VoiceSettingsState fresh = VoiceSettingsState.fromJson(
      const <String, dynamic>{'screenShareCursor': 'sometimes'},
    );
    expect(fresh.screenShareCursor, ScreenShareCursor.automatic);
    expect(fresh.warnAboutSoftwareEncoder, isTrue);
  });

  group('VoiceSettingsState outputRoute', () {
    test('defaults to speaker', () {
      expect(const VoiceSettingsState().outputRoute, VoiceOutputRoute.speaker);
    });

    test('keeps the screen share encoder and defaults older data', () {
      final VoiceSettingsState chosen = const VoiceSettingsState().copyWith(
        screenShareEncoder: EngineEncoderPreference.software,
      );
      expect(
        VoiceSettingsState.fromJson(chosen.toJson()).screenShareEncoder,
        EngineEncoderPreference.software,
      );
      expect(
        VoiceSettingsState.fromJson(
          const <String, Object?>{},
        ).screenShareEncoder,
        EngineEncoderPreference.automatic,
      );
    });

    test('fromJson defaults a missing route to speaker', () {
      final VoiceSettingsState settings = VoiceSettingsState.fromJson(
        <String, dynamic>{},
      );
      expect(settings.outputRoute, VoiceOutputRoute.speaker);
    });

    test('fromJson keeps an older earpiece preference', () {
      final VoiceSettingsState settings = VoiceSettingsState.fromJson(
        <String, dynamic>{'preferSpeakerOutput': false},
      );
      expect(settings.outputRoute, VoiceOutputRoute.earpiece);
    });

    test('fromJson reads the stored route', () {
      final VoiceSettingsState settings = VoiceSettingsState.fromJson(
        <String, dynamic>{'outputRoute': 'headset'},
      );
      expect(settings.outputRoute, VoiceOutputRoute.headset);
    });

    test('does not persist the route override', () {
      const VoiceSettingsState settings = VoiceSettingsState(
        outputRouteOverride: VoiceOutputRoute.earpiece,
        outputDeviceOverride: 7,
      );
      final VoiceSettingsState restored = VoiceSettingsState.fromJson(
        settings.toJson(),
      );
      expect(restored.outputRouteOverride, isNull);
      expect(restored.outputDeviceOverride, isNull);
    });

    test('copyWith keeps or clears the route override', () {
      const VoiceSettingsState settings = VoiceSettingsState(
        outputRouteOverride: VoiceOutputRoute.bluetooth,
        outputDeviceOverride: 7,
      );
      expect(
        settings.copyWith(inputVolume: 50).outputRouteOverride,
        VoiceOutputRoute.bluetooth,
      );
      expect(settings.copyWith(inputVolume: 50).outputDeviceOverride, 7);
      final VoiceSettingsState cleared = settings.copyWith(
        clearOutputRouteOverride: true,
      );
      expect(cleared.outputRouteOverride, isNull);
      expect(cleared.outputDeviceOverride, isNull);
    });
  });

  group('VoiceSettingsState prioritizeSpeakingParticipants', () {
    test('defaults to false', () {
      expect(
        const VoiceSettingsState().prioritizeSpeakingParticipants,
        isFalse,
      );
    });

    test('round-trips through json', () {
      const VoiceSettingsState settings = VoiceSettingsState(
        prioritizeSpeakingParticipants: true,
      );
      final VoiceSettingsState restored = VoiceSettingsState.fromJson(
        settings.toJson(),
      );
      expect(restored.prioritizeSpeakingParticipants, isTrue);
    });

    test(
      'fromJson defaults missing prioritizeSpeakingParticipants to false',
      () {
        final VoiceSettingsState settings = VoiceSettingsState.fromJson(
          <String, dynamic>{},
        );
        expect(settings.prioritizeSpeakingParticipants, isFalse);
      },
    );
  });

  group('VoiceSettingsState participantLocalMutes', () {
    test('defaults to empty', () {
      expect(const VoiceSettingsState().participantLocalMutes, isEmpty);
    });

    test('round-trips through json', () {
      const VoiceSettingsState settings = VoiceSettingsState(
        participantLocalMutes: <String, bool>{'42': true},
      );
      final VoiceSettingsState restored = VoiceSettingsState.fromJson(
        settings.toJson(),
      );
      expect(restored.participantLocalMutes, <String, bool>{'42': true});
    });
  });

  group('VoiceSettingsState noiseSuppressionBackend', () {
    NoiseSuppressionBackend? read(Map<String, dynamic> json) =>
        VoiceSettingsState.fromJson(json).noiseSuppressionBackend;

    test('defaults to null', () {
      expect(read(<String, dynamic>{}), isNull);
    });

    test('migrates saved tiers', () {
      expect(
        read(<String, dynamic>{'noiseSuppressionTier': 'enhanced'}),
        isNull,
      );
      expect(
        read(<String, dynamic>{'noiseSuppressionTier': 'standard'}),
        NoiseSuppressionBackend.standard,
      );
      expect(
        read(<String, dynamic>{'noiseSuppressionTier': 'none'}),
        NoiseSuppressionBackend.none,
      );
    });

    test('migrates the older deep filter flags', () {
      expect(
        read(<String, dynamic>{'deepFilterNoiseSuppression': false}),
        NoiseSuppressionBackend.standard,
      );
      expect(
        read(<String, dynamic>{
          'deepFilterNoiseSuppression': false,
          'noiseSuppression': false,
        }),
        NoiseSuppressionBackend.none,
      );
    });

    test('round trips and wins over the old tier', () {
      for (final NoiseSuppressionBackend? backend in <NoiseSuppressionBackend?>[
        null,
        ...NoiseSuppressionBackend.values,
      ]) {
        expect(
          read(
            VoiceSettingsState(noiseSuppressionBackend: backend).toJson()
              ..['noiseSuppressionTier'] = 'standard',
          ),
          backend,
        );
      }
    });

    test('ignores unknown backends', () {
      expect(
        read(<String, dynamic>{'noiseSuppressionBackend': 'deep_filter'}),
        isNull,
      );
    });
  });

  group('VoiceSettingsState screen share quality', () {
    test('new users start on the Screen share preset', () {
      final VoiceSettingsState settings = VoiceSettingsState.fromJson(
        <String, dynamic>{},
      );
      expect(settings.streamingMode, StreamingMode.screenshare);
      expect(settings.screenShareBitrate, isNull);
    });

    test('saved quality without a preset stays custom', () {
      final VoiceSettingsState settings = VoiceSettingsState.fromJson(
        <String, dynamic>{'screenshareResolution': 'high'},
      );
      expect(settings.streamingMode, StreamingMode.custom);
      expect(settings.screenshareResolution, ScreenshareResolution.high);
    });

    test('round-trips the new fields through json', () {
      const VoiceSettingsState settings = VoiceSettingsState(
        streamingMode: StreamingMode.gaming,
        screenshareResolution: ScreenshareResolution.source,
        videoFrameRate: 120,
        screenShareBitrate: 15000000,
      );
      final VoiceSettingsState restored = VoiceSettingsState.fromJson(
        settings.toJson(),
      );
      expect(restored.streamingMode, StreamingMode.gaming);
      expect(restored.screenshareResolution, ScreenshareResolution.source);
      expect(restored.videoFrameRate, 120);
      expect(restored.screenShareBitrate, 15000000);
    });

    test('retired and out of range values are mapped', () {
      final VoiceSettingsState settings =
          VoiceSettingsState.fromJson(<String, dynamic>{
            'screenshareResolution': 'low_240p',
            'videoFrameRate': 240,
            'screenShareBitrate': -1,
          });
      expect(settings.screenshareResolution, ScreenshareResolution.low480p);
      expect(settings.videoFrameRate, kMaxVideoFrameRate);
      expect(settings.screenShareBitrate, isNull);
    });

    test('copyWith can clear the chosen bitrate', () {
      const VoiceSettingsState settings = VoiceSettingsState(
        screenShareBitrate: 4000000,
      );
      expect(settings.copyWith(videoFrameRate: 60).screenShareBitrate, 4000000);
      expect(
        settings.copyWith(clearScreenShareBitrate: true).screenShareBitrate,
        isNull,
      );
    });
  });
}
