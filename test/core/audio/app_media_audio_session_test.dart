import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:audioplayers/audioplayers.dart' as audioplayers;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/app_media_audio_session.dart';
import 'package:fluxer_app/core/audio/chat_attachment/chat_attachment_audio_session.dart';

void main() {
  late List<Object> calls;
  late bool claimedElsewhere;
  late bool externalCallActive;
  late Completer<void>? setActiveGate;

  AppMediaAudioSession buildSession({
    required AppAudioSessionPlatform platform,
  }) {
    return AppMediaAudioSession(
      platform: platform,
      setGlobalAudioContext: (audioplayers.AudioContext context) async {
        calls.add(context);
      },
      configureSession: (AudioSessionConfiguration configuration) async {
        calls.add(configuration);
      },
      setSessionActive: ({required bool active}) async {
        final Completer<void>? gate = setActiveGate;
        if (gate != null) {
          await gate.future;
        }
        calls.add(active ? 'active' : 'inactive');
      },
      isClaimedElsewhere: () => claimedElsewhere,
      isExternalCallActive: () async => externalCallActive,
    );
  }

  setUp(() {
    calls = <Object>[];
    claimedElsewhere = false;
    externalCallActive = false;
    setActiveGate = null;
  });

  group('iOS', () {
    test(
      'startup configures the media session without activating it',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.ios,
        );

        await session.configure();

        expect(calls, <Object>[
          kAppMediaAudioContext,
          kAppMediaAudioSessionConfig,
        ]);
      },
    );

    test('entering the foreground activates the mixable media session so the '
        'volume buttons control media volume', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );

      await session.setForeground(foreground: true);

      expect(calls, <Object>[
        kAppMediaAudioContext,
        kAppMediaAudioSessionConfig,
        'active',
      ]);
      expect(
        kAppMediaAudioSessionConfig.avAudioSessionCategory,
        AVAudioSessionCategory.playback,
      );
      expect(
        kAppMediaAudioSessionConfig.avAudioSessionCategoryOptions,
        AVAudioSessionCategoryOptions.mixWithOthers,
      );
    });

    test(
      'a repeated foreground sync does not touch the session again',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.ios,
        );

        await session.setForeground(foreground: true);
        calls.clear();
        await session.setForeground(foreground: true);

        expect(calls, isEmpty);
      },
    );

    test('a background launch leaves the session inactive', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );

      await session.setForeground(foreground: false);

      expect(calls, isEmpty);
    });

    test('entering the background releases the session for mixing', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );

      await session.setForeground(foreground: true);
      calls.clear();
      await session.setForeground(foreground: false);

      expect(calls, <Object>[
        'inactive',
        kAppMediaAudioContext,
        kMixableIdleAudioSessionConfig,
      ]);
    });

    test(
      'releasing after a sound in the foreground reactivates the media session',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.ios,
        );

        await session.setForeground(foreground: true);
        calls.clear();
        await session.release();

        expect(calls, <Object>[
          'inactive',
          kAppMediaAudioContext,
          kAppMediaAudioSessionConfig,
          'active',
        ]);
      },
    );

    test('releasing in the background leaves the session inactive', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );

      await session.release();

      expect(calls, <Object>[
        'inactive',
        kAppMediaAudioContext,
        kMixableIdleAudioSessionConfig,
      ]);
    });

    test('a voice call or attachment playback keeps the session through '
        'foreground changes', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );
      claimedElsewhere = true;

      await session.setForeground(foreground: true);
      await session.setForeground(foreground: false);

      expect(calls, isEmpty);
    });

    test(
      'an external system call keeps the session through foreground changes',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.ios,
        );
        externalCallActive = true;

        await session.configure();
        await session.setForeground(foreground: true);
        await session.setForeground(foreground: false);

        expect(calls, isEmpty);
      },
    );

    test(
      'a quick foreground then background settles on the released session',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.ios,
        );
        final Completer<void> gate = Completer<void>();
        setActiveGate = gate;

        final Future<void> foreground = session.setForeground(foreground: true);
        final Future<void> background = session.setForeground(
          foreground: false,
        );
        gate.complete();
        await Future.wait(<Future<void>>[foreground, background]);

        expect(calls, <Object>[
          kAppMediaAudioContext,
          kAppMediaAudioSessionConfig,
          'active',
          'inactive',
          kAppMediaAudioContext,
          kMixableIdleAudioSessionConfig,
        ]);
      },
    );

    test('a finished sound in the foreground deactivates before restoring the '
        'mixable media category, since switching an active ambient session '
        'back to playback stops other apps music', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );

      await session.setForeground(foreground: true);
      calls.clear();
      session.markSfxCategoryApplied();
      await session.restoreAfterSfx();

      expect(calls, <Object>['inactive', kAppMediaAudioContext, 'active']);
      expect(
        kAppMediaAudioContext.iOS.options,
        contains(audioplayers.AVAudioSessionOptions.mixWithOthers),
      );
    });

    test('a restore without a sound category change does nothing', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );

      await session.setForeground(foreground: true);
      calls.clear();
      await session.restoreAfterSfx();

      expect(calls, isEmpty);
    });

    test(
      'a foreground sync after a sound deactivates before changing category',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.ios,
        );

        await session.setForeground(foreground: true);
        calls.clear();
        session.markSfxCategoryApplied();
        await session.syncForegroundSession();
        await session.restoreAfterSfx();

        expect(calls, <Object>[
          'inactive',
          kAppMediaAudioContext,
          kAppMediaAudioSessionConfig,
          'active',
        ]);
      },
    );

    test(
      'a sound that finishes in the background leaves the session alone',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.ios,
        );

        await session.setForeground(foreground: true);
        await session.setForeground(foreground: false);
        calls.clear();
        session.markSfxCategoryApplied();
        await session.restoreAfterSfx();

        expect(calls, isEmpty);
      },
    );

    test('a finished sound leaves a voice call session alone', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.ios,
      );

      await session.setForeground(foreground: true);
      calls.clear();
      claimedElsewhere = true;
      session.markSfxCategoryApplied();
      await session.restoreAfterSfx();

      expect(calls, isEmpty);
    });
  });

  group('Android', () {
    test('a finished sound leaves the session alone', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.android,
      );

      await session.setForeground(foreground: true);
      calls.clear();
      await session.restoreAfterSfx();

      expect(calls, isEmpty);
    });

    test(
      'entering the foreground configures without requesting audio focus',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.android,
        );

        await session.setForeground(foreground: true);
        await session.setForeground(foreground: false);

        expect(calls, <Object>[
          kAppMediaAudioContext,
          kAppMediaAudioSessionConfig,
        ]);
      },
    );

    test('minimising and reopening during a call leaves the call audio alone '
        'so the route and echo cancellation survive', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.android,
      );
      await session.setForeground(foreground: true);
      calls.clear();
      claimedElsewhere = true;

      await session.setForeground(foreground: false);
      await session.setForeground(foreground: true);
      await session.setForeground(foreground: false);
      await session.setForeground(foreground: true);

      expect(calls, isEmpty);
    });

    test('an external system call leaves call audio alone on resume', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.android,
      );
      externalCallActive = true;

      await session.setForeground(foreground: true);
      await session.setForeground(foreground: false);
      await session.setForeground(foreground: true);

      expect(calls, isEmpty);
    });

    test(
      'syncForegroundSession applies media after an external call ends',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.android,
        );
        externalCallActive = true;
        await session.setForeground(foreground: true);
        expect(calls, isEmpty);

        externalCallActive = false;
        await session.syncForegroundSession();

        expect(calls, <Object>[
          kAppMediaAudioContext,
          kAppMediaAudioSessionConfig,
        ]);
      },
    );

    test('the app session counts a joined call as holding the audio', () async {
      ChatAttachmentAudioSession.instance.resetForTest();
      addTearDown(ChatAttachmentAudioSession.instance.resetForTest);
      expect(AppMediaAudioSession.instance.isClaimedElsewhere(), isFalse);

      await ChatAttachmentAudioSession.instance.clearForVoiceCall();
      expect(AppMediaAudioSession.instance.isClaimedElsewhere(), isTrue);

      ChatAttachmentAudioSession.instance.restoreAfterVoiceCall();
      expect(AppMediaAudioSession.instance.isClaimedElsewhere(), isFalse);
    });

    test(
      'the media session comes back on the first resume after the call',
      () async {
        final AppMediaAudioSession session = buildSession(
          platform: AppAudioSessionPlatform.android,
        );
        claimedElsewhere = true;
        await session.setForeground(foreground: true);
        await session.setForeground(foreground: false);
        claimedElsewhere = false;
        externalCallActive = false;

        await session.setForeground(foreground: true);

        expect(calls, <Object>[
          kAppMediaAudioContext,
          kAppMediaAudioSessionConfig,
        ]);
      },
    );

    test('releasing abandons focus without reconfiguring', () async {
      final AppMediaAudioSession session = buildSession(
        platform: AppAudioSessionPlatform.android,
      );

      await session.setForeground(foreground: true);
      calls.clear();
      await session.release();

      expect(calls, <Object>['inactive', kAppMediaAudioContext]);
    });
  });

  test('desktop never touches an audio session', () async {
    final AppMediaAudioSession session = buildSession(
      platform: AppAudioSessionPlatform.other,
    );

    await session.configure();
    await session.setForeground(foreground: true);
    await session.release();
    await session.setForeground(foreground: false);

    expect(calls, isEmpty);
  });
}
