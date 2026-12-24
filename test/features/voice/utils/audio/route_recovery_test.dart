import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/route_recovery.dart';
import 'package:test/test.dart';

void main() {
  group('shouldRecoverVoiceAudioOnDeviceChange', () {
    test('recovers when connected with a LiveKit room', () {
      expect(
        shouldRecoverVoiceAudioOnDeviceChange(
          isConnected: true,
          hasLiveKitRoom: true,
        ),
        isTrue,
      );
    });

    test('skips when not connected', () {
      expect(
        shouldRecoverVoiceAudioOnDeviceChange(
          isConnected: false,
          hasLiveKitRoom: true,
        ),
        isFalse,
      );
    });

    test('skips when room is missing', () {
      expect(
        shouldRecoverVoiceAudioOnDeviceChange(
          isConnected: true,
          hasLiveKitRoom: false,
        ),
        isFalse,
      );
    });
  });

  group('shouldReapplyDesktopAudioOutputOnDeviceChange', () {
    test('reapplies when configured output is still present', () {
      expect(
        shouldReapplyDesktopAudioOutputOnDeviceChange(
          isDesktop: true,
          outputChanged: true,
          configuredOutputDeviceId: 'out-1',
          availableOutputDeviceIds: <String>{'out-1', 'out-2'},
        ),
        isTrue,
      );
    });

    test('skips when configured output is missing', () {
      expect(
        shouldReapplyDesktopAudioOutputOnDeviceChange(
          isDesktop: true,
          outputChanged: true,
          configuredOutputDeviceId: 'out-1',
          availableOutputDeviceIds: <String>{'out-2'},
        ),
        isFalse,
      );
    });
  });

  group('shouldClearMissingDesktopDevice', () {
    bool clears({
      bool isDesktop = true,
      bool devicesChanged = true,
      String configured = 'device-1',
      Set<String> available = const <String>{'device-2'},
    }) => shouldClearMissingDesktopDevice(
      isDesktop: isDesktop,
      devicesChanged: devicesChanged,
      configuredDeviceId: configured,
      availableDeviceIds: available,
    );

    test('clears when the configured device disappeared', () {
      expect(clears(), isTrue);
    });

    test('keeps a present or default device', () {
      expect(clears(available: <String>{'device-1'}), isFalse);
      expect(clears(configured: kDefaultVoiceDeviceId), isFalse);
    });

    test('ignores phones and unchanged devices', () {
      expect(clears(isDesktop: false), isFalse);
      expect(clears(devicesChanged: false), isFalse);
    });
  });

  group('didAudioDeviceIdsChange', () {
    test('returns false when previous snapshot is missing', () {
      expect(
        didAudioDeviceIdsChange(previous: null, current: <String>{'mic-1'}),
        isFalse,
      );
    });

    test('returns false when input devices are unchanged', () {
      expect(
        didAudioDeviceIdsChange(
          previous: <String>{'mic-1'},
          current: <String>{'mic-1'},
        ),
        isFalse,
      );
    });

    test('returns true when input devices changed', () {
      expect(
        didAudioDeviceIdsChange(
          previous: <String>{'mic-1'},
          current: <String>{'mic-2'},
        ),
        isTrue,
      );
    });
  });

  group('shouldRestartAndroidMicrophone', () {
    bool restart({
      bool wasSilenced = false,
      bool isSilenced = false,
      bool hadInputMismatch = false,
      bool hasInputMismatch = false,
      bool wasTelecom = false,
      bool isTelecom = false,
    }) {
      return shouldRestartAndroidMicrophone(
        wasSilenced: wasSilenced,
        isSilenced: isSilenced,
        hadInputMismatch: hadInputMismatch,
        hasInputMismatch: hasInputMismatch,
        wasTelecom: wasTelecom,
        isTelecom: isTelecom,
      );
    }

    test('restarts when the microphone becomes silenced', () {
      expect(restart(isSilenced: true), isTrue);
      expect(restart(wasSilenced: true, isSilenced: true), isFalse);
      expect(restart(wasSilenced: true), isFalse);
    });

    test('restarts when the input stops matching the route', () {
      expect(restart(hasInputMismatch: true), isTrue);
      expect(restart(hadInputMismatch: true, hasInputMismatch: true), isFalse);
      expect(restart(hadInputMismatch: true), isFalse);
    });

    test('restarts when telecom takes over or hands the route back', () {
      expect(restart(isTelecom: true), isTrue);
      expect(restart(wasTelecom: true), isTrue);
      expect(restart(wasTelecom: true, isTelecom: true), isFalse);
    });

    test('ignores events that change nothing', () {
      expect(restart(), isFalse);
    });
  });

  group('isAndroidMicrophoneRestartAllowed', () {
    final DateTime now = DateTime(2026, 12, 14, 12);

    test('allows restarts below the limit', () {
      expect(
        isAndroidMicrophoneRestartAllowed(
          recentRestarts: <DateTime>[
            now.subtract(const Duration(seconds: 10)),
            now.subtract(const Duration(seconds: 20)),
          ],
          now: now,
        ),
        isTrue,
      );
    });

    test('blocks restarts at the limit within the window', () {
      expect(
        isAndroidMicrophoneRestartAllowed(
          recentRestarts: <DateTime>[
            for (int i = 1; i <= kAndroidMicrophoneRestartLimit; i++)
              now.subtract(Duration(seconds: i)),
          ],
          now: now,
        ),
        isFalse,
      );
    });

    test('forgets restarts older than the window', () {
      expect(
        isAndroidMicrophoneRestartAllowed(
          recentRestarts: <DateTime>[
            for (int i = 0; i < kAndroidMicrophoneRestartLimit; i++)
              now.subtract(kAndroidMicrophoneRestartWindow),
          ],
          now: now,
        ),
        isTrue,
      );
    });
  });
}
