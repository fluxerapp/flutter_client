import 'dart:collection';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show MediaStreamTrack;
import 'package:fluxer_app/features/voice/providers/active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeMesh extends ChangeNotifier implements VoiceMeshTransport {
  Set<String> keys = const <String>{};

  void speak(Set<String> next) {
    keys = next;
    notifyListeners();
  }

  @override
  Set<String> get speakingKeys => keys;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MeshVoiceSession extends VoiceSession {
  _MeshVoiceSession(this.mesh);

  final VoiceMeshTransport mesh;

  @override
  VoiceSessionState build() => VoiceSessionState(mesh: mesh);
}

void main() {
  test('reuses the speaking set when only the recent set changes', () {
    fakeAsync((FakeAsync async) {
      final _FakeMesh mesh = _FakeMesh();
      final ProviderContainer container = ProviderContainer(
        overrides: [
          voiceSessionProvider.overrideWith(() => _MeshVoiceSession(mesh)),
        ],
      );
      final List<VoiceActiveSpeakersState> states =
          <VoiceActiveSpeakersState>[];
      container.listen(
        voiceActiveSpeakersProvider,
        (VoiceActiveSpeakersState? _, VoiceActiveSpeakersState next) =>
            states.add(next),
      );

      mesh.speak(<String>{'a'});
      async.elapse(const Duration(milliseconds: 200));
      mesh.speak(const <String>{});
      async.elapse(const Duration(milliseconds: 200));

      final VoiceActiveSpeakersState holding = states.last;
      expect(holding.speakingKeys, isEmpty);
      expect(holding.recentlySpokeKeys, <String>{'a'});

      async.elapse(const Duration(seconds: 5));

      final VoiceActiveSpeakersState settled = states.last;
      expect(settled.recentlySpokeKeys, isEmpty);
      expect(settled.speakingKeys, same(holding.speakingKeys));

      container.dispose();
      async.flushTimers();
    });
  });

  test('does not emit when the speaking set is unchanged', () {
    fakeAsync((FakeAsync async) {
      final _FakeMesh mesh = _FakeMesh();
      final ProviderContainer container = ProviderContainer(
        overrides: [
          voiceSessionProvider.overrideWith(() => _MeshVoiceSession(mesh)),
        ],
      );
      final List<VoiceActiveSpeakersState> states =
          <VoiceActiveSpeakersState>[];
      container.listen(
        voiceActiveSpeakersProvider,
        (VoiceActiveSpeakersState? _, VoiceActiveSpeakersState next) =>
            states.add(next),
      );

      mesh.speak(<String>{'a'});
      async.elapse(const Duration(milliseconds: 200));
      final int emitted = states.length;

      mesh.speak(<String>{'a'});
      async.elapse(const Duration(milliseconds: 200));

      expect(states, hasLength(emitted));

      container.dispose();
      async.flushTimers();
    });
  });

  test(
    'LiveKit room uses local mic visualizer for instant local speaking ring',
    () {
      fakeAsync((FakeAsync async) {
        final _FakeMediaStreamTrack mediaTrack = _FakeMediaStreamTrack();
        final _FakeLocalAudioTrack audioTrack = _FakeLocalAudioTrack(
          mediaTrack,
        );
        final _FakeLocalTrackPublication pub = _FakeLocalTrackPublication(
          audioTrack,
        );
        final _FakeLocalParticipant lp = _FakeLocalParticipant(
          identity: 'me',
          sid: 'PA_me',
          micPub: pub,
        );
        final _FakeRoom room = _FakeRoom(localParticipant: lp);
        final _FakeVisualizer visualizer = _FakeVisualizer(audioTrack);

        final ProviderContainer container = ProviderContainer(
          overrides: [
            voiceSessionProvider.overrideWith(() => _RoomVoiceSession(room)),
            voiceActiveSpeakersProvider.overrideWith(
              () =>
                  VoiceActiveSpeakers(createLocalVisualizer: (_) => visualizer),
            ),
          ],
        )..read(voiceActiveSpeakersProvider);
        async.flushMicrotasks();
        expect(visualizer.started, isTrue);
        expect(
          container.read(voiceActiveSpeakersProvider).speakingKeys,
          isEmpty,
        );

        // Local mic speech lights up immediately without server event.
        visualizer.emitLevel(0.35);
        async.flushMicrotasks();
        expect(
          container.read(voiceActiveSpeakersProvider).speakingKeys,
          containsAll(<String>['me', 'PA_me']),
        );

        // Silence releases after the short hangover even if server lags behind.
        room.emitSpeakers(<Participant>[lp]);
        visualizer.emitLevel(0.01);
        async
          ..flushMicrotasks()
          ..elapse(const Duration(milliseconds: 250));
        expect(
          container.read(voiceActiveSpeakersProvider).speakingKeys,
          isEmpty,
        );

        // Disabled mic track clears speaking immediately.
        visualizer.emitLevel(0.4);
        async.flushMicrotasks();
        expect(
          container.read(voiceActiveSpeakersProvider).speakingKeys,
          contains('me'),
        );
        mediaTrack.enabled = false;
        visualizer.emitLevel(0.4);
        async.flushMicrotasks();
        expect(
          container.read(voiceActiveSpeakersProvider).speakingKeys,
          isEmpty,
        );

        container.dispose();
        async.flushTimers();
      });
    },
  );
}

class _RoomVoiceSession extends VoiceSession {
  _RoomVoiceSession(this.room);

  final Room room;

  @override
  VoiceSessionState build() => VoiceSessionState(liveKitRoom: room);
}

class _FakeMediaStreamTrack implements MediaStreamTrack {
  @override
  bool enabled = true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeLocalAudioTrack implements LocalAudioTrack {
  _FakeLocalAudioTrack(this.mediaStreamTrack);

  @override
  final MediaStreamTrack mediaStreamTrack;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// ignore: avoid_implementing_value_types -- test fake for LiveKit SDK class
class _FakeLocalTrackPublication implements LocalTrackPublication<LocalTrack> {
  _FakeLocalTrackPublication(this.track);

  @override
  final LocalTrack? track;

  @override
  bool muted = false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// ignore: avoid_implementing_value_types -- test fake for LiveKit SDK class
class _FakeLocalParticipant implements LocalParticipant {
  _FakeLocalParticipant({
    required this.identity,
    required this.sid,
    required this.micPub,
  });

  @override
  final String identity;

  @override
  final String sid;

  final LocalTrackPublication<LocalTrack>? micPub;

  @override
  LocalTrackPublication<LocalTrack>? getTrackPublicationBySource(
    TrackSource source,
  ) => source == TrackSource.microphone ? micPub : null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeRoom with EventsEmittable<RoomEvent> implements Room {
  _FakeRoom({required this.localParticipant});

  @override
  final LocalParticipant? localParticipant;

  List<Participant> _speakers = const <Participant>[];

  @override
  UnmodifiableListView<Participant> get activeSpeakers =>
      UnmodifiableListView<Participant>(_speakers);

  void emitSpeakers(List<Participant> speakers) {
    _speakers = speakers;
    // ignore: invalid_use_of_internal_member -- emits test room events
    events.emit(ActiveSpeakersChangedEvent(speakers: speakers));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeVisualizer extends AudioVisualizer {
  _FakeVisualizer(this.track);

  final AudioTrack track;
  bool started = false;

  void emitLevel(double level) {
    // ignore: invalid_use_of_internal_member -- emits test visualizer events
    events.emit(AudioVisualizerEvent(track: track, event: <double>[level]));
  }

  @override
  Future<void> start() async {
    started = true;
  }

  @override
  Future<void> stop() async {
    started = false;
  }
}
