import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeMediaStreamTrack extends Fake implements MediaStreamTrack {
  _FakeMediaStreamTrack(this.id);

  @override
  final String id;
}

class _FakeAudioTrack extends Fake implements AudioTrack {
  _FakeAudioTrack(String id) : mediaStreamTrack = _FakeMediaStreamTrack(id);

  @override
  final MediaStreamTrack mediaStreamTrack;
}

class _FakeMediaParticipant extends ChangeNotifier
    implements VoiceMediaParticipant {
  _FakeMediaParticipant({
    required this.identity,
    required this.userId,
    required this.voiceAudioTracks,
  });

  @override
  final String identity;

  @override
  final String? userId;

  @override
  final Iterable<AudioTrack> voiceAudioTracks;

  @override
  bool get hasCamera => false;

  @override
  VideoTrack? get cameraTrack => null;

  @override
  bool get hasScreenShare => false;

  @override
  VideoTrack? get screenShareTrack => null;

  @override
  bool get hasScreenShareAudio => false;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  VideoDimensions? get screenShareDimensions => null;

  @override
  bool get directConnectionFailed => false;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {}

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {}
}

class _FakeMediaRoom implements VoiceMediaRoom {
  _FakeMediaRoom(this.participants);

  @override
  final Iterable<VoiceMediaParticipant> participants;

  @override
  VoiceMediaParticipant? participantFor({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) => null;
}

void main() {
  group('parseUserIdFromParticipantIdentity', () {
    test('parses user_, mirror, and bare numeric identities', () {
      expect(
        parseUserIdFromParticipantIdentity('user_1563612590859362305'),
        '1563612590859362305',
      );
      expect(
        parseUserIdFromParticipantIdentity(
          'user_1563612590859362305_bison-clock-evia',
        ),
        '1563612590859362305',
      );
      expect(
        parseUserIdFromParticipantIdentity(
          'm:1563612590859362305:bison-clock-evia',
        ),
        '1563612590859362305',
      );
      expect(
        parseUserIdFromParticipantIdentity('1563612590859362305'),
        '1563612590859362305',
      );
      expect(parseUserIdFromParticipantIdentity('bison-clock-evia'), isNull);
      expect(parseUserIdFromParticipantIdentity('viewer_123'), isNull);
      expect(parseUserIdFromParticipantIdentity(''), isNull);
    });
  });

  group('resolveUserIdFromVoiceStates', () {
    test('resolves connectionId and sessionId identities from voice states', () {
      final List<VoiceState> states = <VoiceState>[
        const VoiceState(
          userId: '1563612590859362305',
          sessionId: 'sess-abc',
          connectionId: 'bison-clock-evia',
        ),
      ];
      expect(
        resolveUserIdFromVoiceStates('bison-clock-evia', states),
        '1563612590859362305',
      );
      expect(
        resolveUserIdFromVoiceStates('sess-abc', states),
        '1563612590859362305',
      );
      expect(
        resolveUserIdFromVoiceStates('prefix_bison-clock-evia', states),
        '1563612590859362305',
      );
      expect(resolveUserIdFromVoiceStates('unknown-conn', states), isNull);
    });
  });

  group('resolveParticipantTrackVolume', () {
    test('unity input stays at 1.0', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: 100,
          outputVolumePercent: 100,
        ),
        closeTo(1, 0.0001),
      );
    });

    test('composes percents then boosts', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: 50,
          outputVolumePercent: 50,
        ),
        closeTo(boostedVoiceVolumePercentToTrackVolume(25), 0.0001),
      );
    });

    test('clamps composed boost at 200 percent', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: 150,
          outputVolumePercent: 150,
        ),
        closeTo(boostedVoiceVolumePercentToTrackVolume(200), 0.0001),
      );
    });

    test('applies output volume when participant volume is default', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: kDefaultVoiceVolumePercent,
          outputVolumePercent: 50,
        ),
        closeTo(boostedVoiceVolumePercentToTrackVolume(50), 0.0001),
      );
    });

    test('local mute applies zero gain', () {
      expect(
        resolveParticipantTrackVolume(
          participantVolumePercent: 150,
          outputVolumePercent: 100,
          locallyMuted: true,
        ),
        0,
      );
    });
  });

  group('applyParticipantVolumeToMedia', () {
    test('applies boosted volume via fallback userId resolver and isolates errors', () async {
      final _FakeAudioTrack brokenTrack = _FakeAudioTrack('track-broken');
      final _FakeAudioTrack okTrack = _FakeAudioTrack('track-ok');
      final _FakeMediaParticipant participant = _FakeMediaParticipant(
        identity: 'bison-clock-evia',
        userId: null,
        voiceAudioTracks: <AudioTrack>[brokenTrack, okTrack],
      );
      final _FakeMediaRoom media = _FakeMediaRoom(
        <VoiceMediaParticipant>[participant],
      );
      final Map<String, double> applied = <String, double>{};

      await applyParticipantVolumeToMedia(
        media: media,
        userId: '1563612590859362305',
        participantVolumePercent: 200,
        outputVolumePercent: 100,
        resolveUserId: (VoiceMediaParticipant p) =>
            p.identity == 'bison-clock-evia' ? '1563612590859362305' : p.userId,
        setTrackVolume: (double volume, MediaStreamTrack track) async {
          if (track.id == 'track-broken') {
            throw StateError('stale track');
          }
          applied[track.id!] = volume;
        },
      );

      expect(applied.keys, <String>['track-ok']);
      expect(applied['track-ok'], closeTo(2, 0.0001));
    });

    test('applyAllParticipantVolumesToMedia applies saved volumes for fallback identities', () async {
      final _FakeAudioTrack track = _FakeAudioTrack('track-friend');
      final _FakeMediaParticipant participant = _FakeMediaParticipant(
        identity: 'bison-clock-evia',
        userId: null,
        voiceAudioTracks: <AudioTrack>[track],
      );
      final Map<String, double> applied = <String, double>{};

      await applyAllParticipantVolumesToMedia(
        media: _FakeMediaRoom(<VoiceMediaParticipant>[participant]),
        participantVolumes: const <String, int>{'1563612590859362305': 200},
        participantLocalMutes: const <String, bool>{},
        outputVolumePercent: 100,
        resolveUserId: (VoiceMediaParticipant p) =>
            p.identity == 'bison-clock-evia' ? '1563612590859362305' : p.userId,
        setTrackVolume: (double volume, MediaStreamTrack track) async {
          applied[track.id!] = volume;
        },
      );

      expect(applied['track-friend'], closeTo(2, 0.0001));
    });
  });

  test('defaultParticipantVolumeForUser uses 100 when unset', () {
    expect(
      defaultParticipantVolumeForUser(
        participantVolumes: const <String, int>{},
        userId: '42',
      ),
      kDefaultVoiceVolumePercent,
    );
    expect(
      defaultParticipantVolumeForUser(
        participantVolumes: const <String, int>{'42': 80},
        userId: '42',
      ),
      80,
    );
  });
}
