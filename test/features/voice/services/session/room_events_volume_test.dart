import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeMediaStreamTrack extends Fake implements MediaStreamTrack {
  _FakeMediaStreamTrack(this.id);

  @override
  final String id;
}

class _FakeRemoteAudioTrack extends Fake implements RemoteAudioTrack {
  _FakeRemoteAudioTrack(String id)
    : mediaStreamTrack = _FakeMediaStreamTrack(id);

  @override
  final MediaStreamTrack mediaStreamTrack;
}

class _FakeRemoteParticipant extends Fake implements RemoteParticipant {
  _FakeRemoteParticipant(this.identity);

  @override
  final String identity;
}

class _FakeRemoteTrackPublication extends Fake
    implements RemoteTrackPublication<RemoteAudioTrack> {
  _FakeRemoteTrackPublication({
    required this.participant,
    required this.source,
    required this.track,
  });

  @override
  final RemoteParticipant participant;

  @override
  final TrackSource source;

  @override
  final RemoteAudioTrack? track;
}

class _FakeRoom extends Fake with EventsEmittable<RoomEvent> implements Room {
  @override
  LocalParticipant? get localParticipant => null;
}

class _StaticVoiceSettings extends VoiceSettings {
  _StaticVoiceSettings(this._initial);

  final VoiceSettingsState _initial;

  @override
  VoiceSettingsState build() => _initial;
}

final Provider<SessionContext> _testSessionContextProvider =
    Provider<SessionContext>((Ref ref) {
      VoiceSessionState current = const VoiceSessionState();
      return SessionContext(
        read: () => current,
        write: (VoiceSessionState next) => current = next,
        ref: () => ref,
      );
    });

void main() {
  test('applies saved participant volume when TrackSubscribedEvent fires', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        voiceSettingsProvider.overrideWith(
          () => _StaticVoiceSettings(
            const VoiceSettingsState(
              participantVolumes: <String, int>{'1563612590859362305': 200},
              outputVolume: 100,
            ),
          ),
        ),
        blockedUserIdsProvider.overrideWithValue(const <String>{}),
      ],
    );
    addTearDown(container.dispose);

    final SessionContext ctx = container.read(_testSessionContextProvider);
    final Map<String, double> applied = <String, double>{};
    ctx.remoteAudio.trackVolumeSetter =
        (double volume, MediaStreamTrack track) async {
          applied[track.id!] = volume;
        };

    final _FakeRoom room = _FakeRoom();
    ctx.connectGeneration = 1;
    ctx.roomEvents.bindVoiceRoomEvents(
      room: room,
      attempt: 1,
      resolvedChannelId: 'chan-1',
      resolvedGuildId: 'guild-1',
      connectionId: 'conn-1',
    );
    addTearDown(() async {
      ctx.roomEvents.detachRoomEventsListener();
      await room.events.dispose();
    });

    final _FakeRemoteParticipant friend = _FakeRemoteParticipant(
      'user_1563612590859362305_abc',
    );
    final _FakeRemoteAudioTrack micTrack = _FakeRemoteAudioTrack('mic-1');
    final _FakeRemoteTrackPublication micPub = _FakeRemoteTrackPublication(
      participant: friend,
      source: TrackSource.microphone,
      track: micTrack,
    );
    final _FakeRemoteAudioTrack screenAudioTrack = _FakeRemoteAudioTrack(
      'screen-audio-1',
    );
    final _FakeRemoteTrackPublication screenAudioPub =
        _FakeRemoteTrackPublication(
          participant: friend,
          source: TrackSource.screenShareAudio,
          track: screenAudioTrack,
        );

    room.events.emit(
      TrackSubscribedEvent(
        participant: friend,
        track: micTrack,
        publication: micPub,
      ),
    );
    room.events.emit(
      TrackSubscribedEvent(
        participant: friend,
        track: screenAudioTrack,
        publication: screenAudioPub,
      ),
    );

    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(applied.keys, <String>['mic-1']);
    expect(applied['mic-1'], closeTo(2, 0.0001));

    applied.clear();
    room.events.emit(
      TrackUnmutedEvent(participant: friend, publication: micPub),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(applied['mic-1'], closeTo(2, 0.0001));
  });
}
