import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/app_media_audio_session.dart';
import 'package:fluxer_app/core/audio/chat_attachment/audio_session.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_calls_provider.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../helpers/core_test_provider_overrides.dart';
import 'fluxer_sfx_test.mocks.dart';

const MethodChannel _androidNotificationsChannel = MethodChannel(
  'fluxer_app/android_notifications',
);

class _Pending extends Notifier<List<String>> {
  @override
  List<String> build() => const <String>['10'];
}

@GenerateMocks(<Type>[AudioPlayer])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockAudioPlayer mockLoopPlayer;
  late MockAudioPlayer mockOneShotPlayer;
  late FluxerSFX sfx;
  late StreamController<void> oneShotCompleteController;
  late int restoreCount;
  late int categoryAppliedCount;

  void stubPlayer(MockAudioPlayer player) {
    when(player.setAudioContext(any)).thenAnswer((_) async {
      return;
    });
    when(player.setReleaseMode(any)).thenAnswer((_) async {
      return;
    });
    when(player.setSource(any)).thenAnswer((_) async {
      return;
    });
    when(player.stop()).thenAnswer((_) async {
      return;
    });
    when(player.setVolume(any)).thenAnswer((_) async {
      return;
    });
    when(player.resume()).thenAnswer((_) async {
      return;
    });
    when(player.play(any)).thenAnswer((_) async {
      return;
    });
  }

  Future<void> claimAttachment({required bool playing}) {
    return ChatAttachmentAudioSession.instance.claim(
      hostId: 'host',
      mediaItem: const MediaItem(id: 'attachment', title: 'Voice message'),
      callbacks: ChatAttachmentAudioHostCallbacks(
        onPauseRequested: () async {},
        onResumeRequested: () async {},
        onSeekRequested: (Duration _) async {},
        onStopRequested: () async {},
      ),
      playing: playing,
      position: Duration.zero,
      bufferedPosition: Duration.zero,
      speed: 1,
    );
  }

  setUp(() {
    restoreCount = 0;
    categoryAppliedCount = 0;
    mockLoopPlayer = MockAudioPlayer();
    mockOneShotPlayer = MockAudioPlayer();
    oneShotCompleteController = StreamController<void>.broadcast();
    when(
      mockOneShotPlayer.onPlayerComplete,
    ).thenAnswer((_) => oneShotCompleteController.stream);
    sfx = FluxerSFX(
      loopPlayer: mockLoopPlayer,
      oneShotPlayer: mockOneShotPlayer,
      restoreAfterNotification: () async {
        restoreCount++;
      },
      onSfxCategoryApplied: () {
        categoryAppliedCount++;
      },
    );
  });

  tearDown(() async {
    await oneShotCompleteController.close();
  });

  group('audioContextForSfxClip', () {
    test('message clips use the notification context', () {
      expect(
        audioContextForSfxClip(
          FluxerSfxClip.message,
          ignoreRingerPolicy: false,
          isIncomingRingLoop: false,
        ),
        kNotificationSfxContext,
      );
    });

    test('session feedback clips use media mixable context', () {
      expect(
        audioContextForSfxClip(
          FluxerSfxClip.mute,
          ignoreRingerPolicy: false,
          isIncomingRingLoop: false,
        ),
        kSessionFeedbackSfxContext,
      );
    });

    test('preview playback can ignore ringer policy', () {
      expect(
        audioContextForSfxClip(
          FluxerSfxClip.message,
          ignoreRingerPolicy: true,
          isIncomingRingLoop: false,
        ),
        kSessionFeedbackSfxContext,
      );
    });
  });

  group('android audio attributes', () {
    test('message sounds mix with other media as notifications', () {
      final AudioContextAndroid android = kNotificationSfxContext.android;
      expect(android.usageType, AndroidUsageType.notification);
      expect(android.contentType, AndroidContentType.sonification);
      expect(android.audioFocus, AndroidAudioFocus.none);
    });

    test('only the incoming ring loop plays as a ringtone', () {
      expect(
        kIncomingRingLoopContext.android.usageType,
        AndroidUsageType.notificationRingtone,
      );
      expect(
        kSessionFeedbackSfxContext.android.usageType,
        isNot(AndroidUsageType.notificationRingtone),
      );
    });
  });

  group('playOneShot', () {
    setUp(() {
      stubPlayer(mockOneShotPlayer);
    });

    test('turns off the per-frame position updater on both players', () {
      verify(mockOneShotPlayer.positionUpdater = null).called(1);
      verify(mockLoopPlayer.positionUpdater = null).called(1);
    });

    test('uses notification context for message sounds', () async {
      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
    });

    test('keeps the loaded clip and only rewinds it between pings', () async {
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.message);

      verify(mockOneShotPlayer.setReleaseMode(ReleaseMode.stop)).called(1);
      verify(mockOneShotPlayer.setSource(any)).called(1);
      verify(mockOneShotPlayer.setVolume(any)).called(1);
      verify(mockOneShotPlayer.stop()).called(1);
      verify(mockOneShotPlayer.resume()).called(2);
      verifyNever(mockOneShotPlayer.play(any));
    });

    test('loads a new source when the clip changes', () async {
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.sameChannelMessage);

      verify(mockOneShotPlayer.setSource(any)).called(2);
      verify(mockOneShotPlayer.resume()).called(2);
    });

    test('uses session feedback context for voice ui sounds', () async {
      await sfx.playOneShot(FluxerSfxClip.mute);

      verify(
        mockOneShotPlayer.setAudioContext(kSessionFeedbackSfxContext),
      ).called(1);
    });
  });

  group('Android message pings', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      ChatAttachmentAudioSession.instance.resetForTest();
      stubPlayer(mockOneShotPlayer);
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      ChatAttachmentAudioSession.instance.resetForTest();
    });

    test('back to back pings apply the notification context once', () async {
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
    });

    test('a finished ping never restores the audio session', () async {
      await claimAttachment(playing: false);

      await sfx.playOneShot(FluxerSfxClip.message);
      oneShotCompleteController.add(null);
      await pumpEventQueue();

      expect(restoreCount, 0);
    });
  });

  group('iOS message pings', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      ChatAttachmentAudioSession.instance.resetForTest();
      stubPlayer(mockOneShotPlayer);
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      ChatAttachmentAudioSession.instance.resetForTest();
    });

    test('every ping applies the ringer respecting context', () async {
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(2);
    });

    test('a finished ping restores the media category once', () async {
      await sfx.playOneShot(FluxerSfxClip.message);
      expect(categoryAppliedCount, 1);
      expect(restoreCount, 0);

      oneShotCompleteController.add(null);
      await pumpEventQueue();

      expect(restoreCount, 1);
    });

    test('only the latest of overlapping pings restores', () async {
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.message);

      oneShotCompleteController.add(null);
      await pumpEventQueue();

      expect(restoreCount, 1);
    });

    test('a paused attachment does not stop the ping from mixing', () async {
      await claimAttachment(playing: false);

      expect(ChatAttachmentAudioSession.instance.isPlaying, isFalse);
      await sfx.playOneShot(FluxerSfxClip.message);
      oneShotCompleteController.add(null);
      await pumpEventQueue();

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
      expect(restoreCount, 1);
    });

    test('a playing attachment keeps its session during a ping', () async {
      await claimAttachment(playing: true);

      expect(ChatAttachmentAudioSession.instance.isPlaying, isTrue);
      await sfx.playOneShot(FluxerSfxClip.message);
      oneShotCompleteController.add(null);
      await pumpEventQueue();

      verifyNever(mockOneShotPlayer.setAudioContext(any));
      verify(mockOneShotPlayer.resume()).called(1);
      expect(categoryAppliedCount, 0);
      expect(restoreCount, 0);
    });
  });

  group('startLoop', () {
    test(
      'does not play incoming ring when android ringer is silenced',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(_androidNotificationsChannel, (
              MethodCall call,
            ) async {
              if (call.method == 'isNotificationSoundSuppressed') {
                return true;
              }
              return null;
            });
        when(mockLoopPlayer.setAudioContext(any)).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.setReleaseMode(any)).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.stop()).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.setVolume(any)).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.play(any)).thenAnswer((_) async {
          return;
        });

        await sfx.startLoop(FluxerSfxClip.incomingRing);

        verifyNever(mockLoopPlayer.play(any));
        debugDefaultTargetPlatformOverride = null;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(_androidNotificationsChannel, null);
      },
    );

    test('uses incoming ring context for the ring loop', () async {
      when(mockLoopPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.setReleaseMode(any)).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.stop()).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.setVolume(any)).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.play(any)).thenAnswer((_) async {
        return;
      });

      await sfx.startLoop(FluxerSfxClip.incomingRing);
      await sfx.startLoop(FluxerSfxClip.incomingRing);

      verify(
        mockLoopPlayer.setAudioContext(kIncomingRingLoopContext),
      ).called(1);
      verify(mockLoopPlayer.setReleaseMode(ReleaseMode.loop)).called(1);
      verify(mockLoopPlayer.stop()).called(1);
      verify(mockLoopPlayer.setVolume(any)).called(2);
      verify(mockLoopPlayer.play(any)).called(1);
    });
  });

  group('stopLoop', () {
    test('restores app media context after stopping the ring', () async {
      when(mockLoopPlayer.stop()).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });

      await sfx.stopLoop();

      verify(mockLoopPlayer.stop()).called(1);
      verify(
        mockOneShotPlayer.setAudioContext(kAppMediaAudioContext),
      ).called(1);
      verify(mockLoopPlayer.setAudioContext(kAppMediaAudioContext)).called(1);
    });
  });

  group('stopLoop during startLoop', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      stubPlayer(mockLoopPlayer);
      stubPlayer(mockOneShotPlayer);
    });

    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('a stop before playback keeps the loop silent', () async {
      final Completer<void> release = Completer<void>();
      when(
        mockLoopPlayer.setReleaseMode(any),
      ).thenAnswer((_) => release.future);

      final Future<bool> started = sfx.startLoop(FluxerSfxClip.incomingRing);
      await pumpEventQueue();
      await sfx.stopLoop();
      release.complete();

      expect(await started, isFalse);
      verifyNever(mockLoopPlayer.play(any));
    });

    test('a stop while playback begins stops the player again', () async {
      final Completer<void> playing = Completer<void>();
      when(mockLoopPlayer.play(any)).thenAnswer((_) => playing.future);

      final Future<bool> started = sfx.startLoop(FluxerSfxClip.incomingRing);
      await pumpEventQueue();
      await sfx.stopLoop();
      clearInteractions(mockLoopPlayer);
      playing.complete();

      expect(await started, isFalse);
      verify(mockLoopPlayer.stop()).called(1);
    });

    test('a new start after the stop still plays', () async {
      final Completer<void> release = Completer<void>();
      when(
        mockLoopPlayer.setReleaseMode(any),
      ).thenAnswer((_) => release.future);

      final Future<bool> first = sfx.startLoop(FluxerSfxClip.incomingRing);
      await pumpEventQueue();
      await sfx.stopLoop();
      final Future<bool> second = sfx.startLoop(FluxerSfxClip.incomingRing);
      release.complete();

      expect(await first, isFalse);
      expect(await second, isTrue);
      verify(mockLoopPlayer.play(any)).called(1);
    });

    test('a ring cancelled while it starts is stopped', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      final Completer<void> playing = Completer<void>();
      when(mockLoopPlayer.play(any)).thenAnswer((_) => playing.future);
      final NotifierProvider<_Pending, List<String>> pending =
          NotifierProvider<_Pending, List<String>>(_Pending.new);
      final ProviderContainer container = ProviderContainer(
        overrides: coreTestProviderOverrides(
          extra: [
            fluxerSfxProvider.overrideWithValue(sfx),
            pendingIncomingVoiceChannelIdsProvider.overrideWith(
              (Ref ref) => ref.watch(pending),
            ),
          ],
        ),
      );
      addTearDown(container.dispose);
      container.listen(fluxerSfxIncomingRingBindingProvider, (_, _) {});
      await pumpEventQueue();
      verify(mockLoopPlayer.play(any)).called(1);
      clearInteractions(mockLoopPlayer);

      container.read(pending.notifier).state = const <String>[];
      await pumpEventQueue();
      playing.complete();
      await pumpEventQueue();

      verify(mockLoopPlayer.stop()).called(2);
      verifyNever(mockLoopPlayer.play(any));
    });
  });

  group('Android voice call audio route', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      ChatAttachmentAudioSession.instance.resetForTest();
      for (final MockAudioPlayer player in <MockAudioPlayer>[
        mockOneShotPlayer,
        mockLoopPlayer,
      ]) {
        stubPlayer(player);
      }
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      ChatAttachmentAudioSession.instance.resetForTest();
    });

    test('sounds during a call leave the audio mode and route alone', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();

      await sfx.playOneShot(FluxerSfxClip.userJoin);
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.startLoop(FluxerSfxClip.incomingRing);
      await sfx.stopLoop();

      verifyNever(mockOneShotPlayer.setAudioContext(any));
      verifyNever(mockLoopPlayer.setAudioContext(any));
      verify(mockOneShotPlayer.resume()).called(2);
      verify(mockLoopPlayer.play(any)).called(1);
    });

    test('the sound context applies again once the call ends', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();
      await sfx.playOneShot(FluxerSfxClip.message);
      ChatAttachmentAudioSession.instance.restoreAfterVoiceCall();

      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
    });
  });

  group('iOS voice call audio session', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      ChatAttachmentAudioSession.instance.resetForTest();
      for (final MockAudioPlayer player in <MockAudioPlayer>[
        mockOneShotPlayer,
        mockLoopPlayer,
      ]) {
        stubPlayer(player);
      }
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      ChatAttachmentAudioSession.instance.resetForTest();
    });

    test('sounds during a call keep the call audio session category', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();

      expect(voiceCallOwnsAudioSession(), isTrue);
      await sfx.playOneShot(FluxerSfxClip.userJoin);
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.mute, ignoreRingerPolicy: true);

      verifyNever(mockOneShotPlayer.setAudioContext(any));
      verify(mockOneShotPlayer.resume()).called(3);
    });

    test('sound contexts apply again once the call ends', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();
      await sfx.playOneShot(FluxerSfxClip.message);
      ChatAttachmentAudioSession.instance.restoreAfterVoiceCall();

      expect(voiceCallOwnsAudioSession(), isFalse);
      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
    });
  });

  group('dispose', () {
    test('disposes both players', () async {
      when(mockLoopPlayer.dispose()).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.dispose()).thenAnswer((_) async {
        return;
      });

      await sfx.dispose();

      verify(mockLoopPlayer.dispose()).called(1);
      verify(mockOneShotPlayer.dispose()).called(1);
    });
  });
}
