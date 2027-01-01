import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/utils/media/video_claims.dart';
import 'package:fluxer_app/features/voice/utils/media/video_subscription.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeVideoTrack extends Fake implements VideoTrack {}

class _FakeParticipant extends ChangeNotifier implements VoiceMediaParticipant {
  final List<({TrackSource source, bool wanted, VideoQuality? quality})> video =
      <({TrackSource source, bool wanted, VideoQuality? quality})>[];
  final List<bool> screenAudio = <bool>[];
  VideoTrack? track;
  int listeners = 0;
  bool failNextVideo = false;

  @override
  void addListener(VoidCallback listener) {
    listeners++;
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    listeners--;
    super.removeListener(listener);
  }

  void emit() => notifyListeners();

  @override
  String get identity => 'user_1_conn';

  @override
  String? get userId => '1';

  @override
  bool get hasCamera => true;

  @override
  VoiceVideo? get cameraTrack => WebRtcVoiceVideo.of(track);

  @override
  bool get hasScreenShare => true;

  @override
  VoiceVideo? get screenShareTrack => WebRtcVoiceVideo.of(track);

  @override
  bool hasSeparateScreenShareAudio = false;

  @override
  bool get hasScreenShareAudio => true;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  VideoDimensions? get screenShareDimensions => null;

  @override
  Iterable<AudioTrack> get voiceAudioTracks => const <AudioTrack>[];

  @override
  bool get directConnectionFailed => false;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {
    video.add((source: source, wanted: wanted, quality: quality));
    if (failNextVideo) {
      failNextVideo = false;
      throw StateError('failed');
    }
  }

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {
    screenAudio.add(wanted);
  }
}

void main() {
  testWidgets('highest claimed quality wins', (WidgetTester tester) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);

    final VoiceVideoClaim low = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    final VoiceVideoClaim high = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.HIGH,
    );
    await tester.pump();
    expect(participant.video.last.quality, VideoQuality.HIGH);

    high.release();
    await tester.pump();
    expect(participant.video.last.quality, VideoQuality.LOW);
    expect(participant.video.last.wanted, isTrue);

    low.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('quality is re-applied when the track arrives', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);
    await tester.pump();
    expect(participant.video, hasLength(1));

    participant
      ..track = _FakeVideoTrack()
      ..emit();
    await tester.pump();

    expect(participant.video, hasLength(2));
    expect(participant.video.last.quality, VideoQuality.LOW);

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('unrelated notifications do not resend subscriptions', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);

    participant
      ..emit()
      ..emit();
    await tester.pump();

    expect(participant.video, hasLength(1));

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('last release unsubscribes after the grace period', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW).release();

    expect(participant.video.where((e) => !e.wanted), isEmpty);
    expect(participant.listeners, 1);

    await tester.pump(kVoiceVideoUnsubscribeGrace);

    expect(participant.video.last.wanted, isFalse);
    expect(participant.video.last.source, TrackSource.camera);
    expect(participant.listeners, 0);
  });

  testWidgets('a new claim during the grace period keeps the track', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);
    claims.claim(TrackSource.camera, quality: VideoQuality.LOW).release();

    await tester.pump(const Duration(milliseconds: 100));
    final VoiceVideoClaim next = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    await tester.pump(kVoiceVideoUnsubscribeGrace);

    expect(participant.video.where((e) => !e.wanted), isEmpty);

    next.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('screen share claims pair the audio subscription', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.screenShareVideo, quality: VideoQuality.HIGH);
    await tester.pump();
    expect(participant.screenAudio, <bool>[true]);

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.screenAudio, <bool>[true, false]);
  });

  testWidgets('sources are tracked independently', (WidgetTester tester) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);
    final VoiceVideoClaim camera = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    final VoiceVideoClaim screen = claims.claim(
      TrackSource.screenShareVideo,
      quality: VideoQuality.HIGH,
    );

    camera.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);

    expect(participant.video.last.source, TrackSource.camera);
    expect(participant.video.last.wanted, isFalse);
    expect(participant.listeners, 1);

    screen.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.listeners, 0);
  });

  testWidgets('a failed subscribe retries on the next notification', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant()
      ..failNextVideo = true;
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);
    await tester.pump();

    participant.emit();
    await tester.pump();

    expect(participant.video, hasLength(2));

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('claims never call the participant synchronously', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);

    expect(participant.video, isEmpty);

    await tester.pump();
    expect(participant.video, hasLength(1));

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('double release is ignored', (WidgetTester tester) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);
    final VoiceVideoClaim first = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    final VoiceVideoClaim second = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.HIGH,
    );

    first
      ..release()
      ..release();
    await tester.pump();

    expect(participant.video.where((e) => !e.wanted), isEmpty);
    second.update(VideoQuality.MEDIUM);
    await tester.pump();
    expect(participant.video.last.quality, VideoQuality.MEDIUM);
  });

  group('background focus', () {
    tearDown(VoiceVideoClaims.debugResetBackgroundFocus);

    testWidgets('suspends cameras outside the focus and restores on resume', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant focus = _FakeParticipant();
      final _FakeParticipant other = _FakeParticipant();
      final VoiceVideoClaim focusClaim = VoiceVideoClaims.of(
        focus,
      ).claim(TrackSource.camera, quality: VideoQuality.HIGH);
      final VoiceVideoClaim otherClaim = VoiceVideoClaims.of(
        other,
      ).claim(TrackSource.camera, quality: VideoQuality.HIGH);
      await tester.pump();

      VoiceVideoClaims.setBackgroundFocus(
        backgrounded: true,
        participant: focus,
        source: TrackSource.camera,
        quality: VideoQuality.LOW,
      );
      await tester.pump();
      expect(focus.video.last.quality, VideoQuality.LOW);
      expect(other.video.last.wanted, isTrue);

      await tester.pump(kVoiceVideoUnsubscribeGrace);
      await tester.pump();
      expect(other.video.last.wanted, isFalse);

      VoiceVideoClaims.setBackgroundFocus(backgrounded: false);
      await tester.pump();
      expect(other.video.last.wanted, isTrue);
      expect(other.video.last.quality, VideoQuality.HIGH);
      expect(focus.video.last.quality, VideoQuality.HIGH);

      focusClaim.release();
      otherClaim.release();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    });

    testWidgets('a quick resume keeps the subscription', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant other = _FakeParticipant();
      final VoiceVideoClaim claim = VoiceVideoClaims.of(
        other,
      ).claim(TrackSource.camera, quality: VideoQuality.MEDIUM);
      await tester.pump();
      final int sent = other.video.length;

      VoiceVideoClaims.setBackgroundFocus(backgrounded: true);
      await tester.pump(const Duration(milliseconds: 100));
      VoiceVideoClaims.setBackgroundFocus(backgrounded: false);
      await tester.pump(kVoiceVideoUnsubscribeGrace);

      expect(other.video, hasLength(sent));

      claim.release();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    });

    testWidgets('screen shares stay subscribed in the background', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant sharer = _FakeParticipant();
      final VoiceVideoClaim claim = VoiceVideoClaims.of(
        sharer,
      ).claim(TrackSource.screenShareVideo, quality: VideoQuality.HIGH);
      await tester.pump();
      final int sent = sharer.video.length;

      VoiceVideoClaims.setBackgroundFocus(backgrounded: true);
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      await tester.pump();

      expect(sharer.video, hasLength(sent));
      expect(sharer.video.last.wanted, isTrue);

      claim.release();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    });
  });

  testWidgets('a hidden share stops only when its audio is separate', (
    WidgetTester tester,
  ) async {
    addTearDown(VoiceVideoClaims.debugResetBackgroundFocus);
    for (final bool separate in <bool>[false, true]) {
      final _FakeParticipant participant = _FakeParticipant()
        ..hasSeparateScreenShareAudio = separate;
      final VoiceVideoClaim claim = VoiceVideoClaims.of(
        participant,
      ).claim(TrackSource.screenShareVideo, quality: VideoQuality.HIGH);
      await tester.pump();
      VoiceVideoClaims.setBackgroundFocus(backgrounded: true);
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      expect(participant.video.last.wanted, !separate);
      VoiceVideoClaims.setBackgroundFocus(backgrounded: false);
      await tester.pump();
      expect(participant.video.last.wanted, isTrue);
      claim.release();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    }
  });
}
