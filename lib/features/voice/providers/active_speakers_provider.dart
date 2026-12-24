import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/utils/audio/visualizer_level.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_speakers_provider.g.dart';

const Duration _kRecentlySpokeHold = Duration(milliseconds: 4500);

const Duration _kSpeakerDebounce = Duration(milliseconds: 100);

const double _kLocalSpeakingStartLevel = 0.14;
const double _kLocalSpeakingContinueLevel = 0.10;
const Duration _kLocalSpeakingRelease = Duration(milliseconds: 220);

typedef LocalSpeakerVisualizerFactory =
    AudioVisualizer Function(AudioTrack track);

AudioVisualizer _defaultLocalSpeakerVisualizer(AudioTrack track) =>
    createVisualizer(
      track,
      options: const AudioVisualizerOptions(
        barCount: 8,
        smoothTransition: false,
      ),
    );

class VoiceActiveSpeakersState {
  const VoiceActiveSpeakersState({
    this.speakingKeys = const <String>{},
    this.recentlySpokeKeys = const <String>{},
  });

  final Set<String> speakingKeys;
  final Set<String> recentlySpokeKeys;

  bool isParticipantSpeaking(VoiceMediaParticipant? participant) {
    if (participant == null) {
      return false;
    }
    return speakingKeys.contains(participant.identity);
  }

  bool participantSpokeRecently(VoiceMediaParticipant? participant) {
    if (participant == null) {
      return false;
    }
    if (isParticipantSpeaking(participant)) {
      return true;
    }
    return recentlySpokeKeys.contains(participant.identity);
  }
}

@Riverpod(keepAlive: true)
class VoiceActiveSpeakers extends _$VoiceActiveSpeakers {
  VoiceActiveSpeakers({LocalSpeakerVisualizerFactory? createLocalVisualizer})
    : _createLocalVisualizer =
          createLocalVisualizer ?? _defaultLocalSpeakerVisualizer;

  final LocalSpeakerVisualizerFactory _createLocalVisualizer;
  EventsListener<RoomEvent>? _listener;
  Room? _attachedRoom;
  VoiceMeshTransport? _attachedMesh;
  VoidCallback? _meshListener;
  final Map<String, Timer> _holdTimers = <String, Timer>{};
  Set<String> _speakingKeys = <String>{};
  Set<String> _remoteSpeakingKeys = const <String>{};
  final Set<String> _recentlySpokeKeys = <String>{};
  Timer? _debounceTimer;
  bool _hasPendingEmit = false;
  Set<String> _emittedSpeakingKeys = const <String>{};
  Set<String> _emittedRecentlySpokeKeys = const <String>{};

  // Drive the local user's speaking ring directly from the local mic track
  // instead of waiting for LiveKit's server-side ActiveSpeakersUpdate round-trip.
  AudioTrack? _localMicTrack;
  AudioVisualizer? _localVisualizer;
  EventsListener<AudioVisualizerEvent>? _localVisualizerListener;
  Timer? _localReleaseTimer;
  int _localVisualizerGeneration = 0;
  bool _localVisualizerActive = false;
  bool _localSpeaking = false;

  @override
  VoiceActiveSpeakersState build() {
    final (Room? room, VoiceMeshTransport? mesh) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (s.liveKitRoom, s.mesh),
      ),
    );
    ref.onDispose(_detachForDispose);
    _attachTo(room, mesh);
    return const VoiceActiveSpeakersState();
  }

  void _attachTo(Room? room, VoiceMeshTransport? mesh) {
    if (identical(_attachedRoom, room) && identical(_attachedMesh, mesh)) {
      return;
    }
    _detach();
    if (mesh != null) {
      _attachedMesh = mesh;
      void listener() => _handleSpeakingKeys(mesh.speakingKeys);
      _meshListener = listener;
      mesh.addListener(listener);
      listener();
      return;
    }
    if (room == null) {
      return;
    }
    _attachedRoom = room;
    final EventsListener<RoomEvent> listener = room.createListener();
    _listener = listener;
    listener
      ..on<ActiveSpeakersChangedEvent>((ActiveSpeakersChangedEvent event) {
        _handleSpeakers(event.speakers);
      })
      ..on<LocalTrackPublishedEvent>((_) => _syncLocalMicMonitor())
      ..on<LocalTrackUnpublishedEvent>((_) => _syncLocalMicMonitor())
      ..on<TrackMutedEvent>((TrackMutedEvent event) {
        if (identical(event.participant, _attachedRoom?.localParticipant)) {
          _syncLocalMicMonitor();
        }
      })
      ..on<TrackUnmutedEvent>((TrackUnmutedEvent event) {
        if (identical(event.participant, _attachedRoom?.localParticipant)) {
          _syncLocalMicMonitor();
        }
      });
    _handleSpeakers(room.activeSpeakers);
    _syncLocalMicMonitor();
  }

  AudioTrack? _activeLocalMicTrack(Room room) {
    final LocalParticipant? lp = room.localParticipant;
    final LocalTrackPublication<LocalTrack>? publication = lp
        ?.getTrackPublicationBySource(TrackSource.microphone);
    final Track? track = publication?.track;
    if (publication == null || publication.muted || track is! AudioTrack) {
      return null;
    }
    return track;
  }

  void _syncLocalMicMonitor() {
    final Room? room = _attachedRoom;
    final AudioTrack? track = room == null ? null : _activeLocalMicTrack(room);
    if (identical(track, _localMicTrack)) {
      return;
    }
    unawaited(_attachLocalMicTrack(track));
  }

  Future<void> _attachLocalMicTrack(AudioTrack? track) async {
    _localMicTrack = track;
    final int generation = ++_localVisualizerGeneration;
    if (track == null) {
      _setLocalSpeaking(speaking: false, immediate: true);
    }
    await _teardownLocalVisualizer();
    if (generation != _localVisualizerGeneration) {
      return;
    }
    if (track == null) {
      return;
    }
    try {
      final AudioVisualizer visualizer = _createLocalVisualizer(track);
      _localVisualizer = visualizer;
      _localVisualizerListener = visualizer.createListener()
        ..on<AudioVisualizerEvent>((AudioVisualizerEvent event) {
          if (generation != _localVisualizerGeneration) {
            return;
          }
          _handleLocalMicLevel(track, audioVisualizerPeak(event));
        });
      await visualizer.start();
      if (generation != _localVisualizerGeneration) {
        await _teardownLocalVisualizer();
        return;
      }
      _localVisualizerActive = true;
      _recomputeRoomSpeakingKeys();
    } on Object {
      if (generation == _localVisualizerGeneration) {
        await _teardownLocalVisualizer();
        _setLocalSpeaking(speaking: false);
      }
    }
  }

  Future<void> _teardownLocalVisualizer() async {
    _localReleaseTimer?.cancel();
    _localReleaseTimer = null;
    _localVisualizerActive = false;
    final EventsListener<AudioVisualizerEvent>? listener =
        _localVisualizerListener;
    final AudioVisualizer? visualizer = _localVisualizer;
    _localVisualizerListener = null;
    _localVisualizer = null;
    await listener?.dispose();
    await visualizer?.stop();
    await visualizer?.dispose();
  }

  void _handleLocalMicLevel(AudioTrack track, double level) {
    if (!track.mediaStreamTrack.enabled) {
      _localReleaseTimer?.cancel();
      _localReleaseTimer = null;
      _setLocalSpeaking(speaking: false);
      return;
    }
    final double threshold = _localSpeaking
        ? _kLocalSpeakingContinueLevel
        : _kLocalSpeakingStartLevel;
    if (level >= threshold) {
      _localReleaseTimer?.cancel();
      _localReleaseTimer = null;
      _setLocalSpeaking(speaking: true, immediate: true);
      return;
    }
    if (!_localSpeaking || _localReleaseTimer != null) {
      return;
    }
    _localReleaseTimer = Timer(_kLocalSpeakingRelease, () {
      _localReleaseTimer = null;
      _setLocalSpeaking(speaking: false);
    });
  }

  void _setLocalSpeaking({required bool speaking, bool immediate = false}) {
    if (_localSpeaking == speaking) {
      return;
    }
    _localSpeaking = speaking;
    _recomputeRoomSpeakingKeys(immediate: immediate);
  }

  Set<String> _localParticipantKeys() {
    final LocalParticipant? lp = _attachedRoom?.localParticipant;
    if (lp == null) {
      return const <String>{};
    }
    return <String>{
      if (lp.identity.isNotEmpty) lp.identity,
      if (lp.sid.isNotEmpty) lp.sid,
    };
  }

  void _handleSpeakers(List<Participant> speakers) {
    _remoteSpeakingKeys = <String>{
      for (final Participant speaker in speakers) ...<String>[
        if (speaker.identity.isNotEmpty) speaker.identity,
        if (speaker.sid.isNotEmpty) speaker.sid,
      ],
    };
    _recomputeRoomSpeakingKeys();
  }

  void _recomputeRoomSpeakingKeys({bool immediate = false}) {
    if (_attachedRoom == null) {
      return;
    }
    if (!_localVisualizerActive) {
      _handleSpeakingKeys(_remoteSpeakingKeys, immediate: immediate);
      return;
    }
    final Set<String> localKeys = _localParticipantKeys();
    final Set<String> merged = <String>{
      for (final String key in _remoteSpeakingKeys)
        if (!localKeys.contains(key)) key,
      if (_localSpeaking) ...localKeys,
    };
    _handleSpeakingKeys(merged, immediate: immediate);
  }

  void _handleSpeakingKeys(Set<String> next, {bool immediate = false}) {
    if (setEquals(next, _speakingKeys)) {
      return;
    }
    for (final String key in _speakingKeys) {
      if (!next.contains(key)) {
        _startHold(key);
      }
    }
    for (final String key in next) {
      _holdTimers.remove(key)?.cancel();
      _recentlySpokeKeys.remove(key);
    }
    _speakingKeys = next;
    if (immediate) {
      _emitImmediate();
    } else {
      _scheduleEmit();
    }
  }

  void _emitImmediate() {
    _debounceTimer?.cancel();
    _debounceTimer = null;
    _hasPendingEmit = false;
    _emit();
  }

  void _scheduleEmit() {
    if (_debounceTimer != null) {
      _hasPendingEmit = true;
      return;
    }
    _emit();
    _debounceTimer = Timer(_kSpeakerDebounce, () {
      _debounceTimer = null;
      if (_hasPendingEmit) {
        _hasPendingEmit = false;
        _emit();
      }
    });
  }

  void _startHold(String key) {
    _holdTimers.remove(key)?.cancel();
    _recentlySpokeKeys.add(key);
    _holdTimers[key] = Timer(_kRecentlySpokeHold, () {
      _holdTimers.remove(key);
      _recentlySpokeKeys.remove(key);
      _scheduleEmit();
    });
  }

  void _emit() {
    final bool speakingChanged = !setEquals(
      _speakingKeys,
      _emittedSpeakingKeys,
    );
    final bool recentChanged = !setEquals(
      _recentlySpokeKeys,
      _emittedRecentlySpokeKeys,
    );
    if (!speakingChanged && !recentChanged) {
      return;
    }
    if (speakingChanged) {
      _emittedSpeakingKeys = Set<String>.unmodifiable(_speakingKeys);
    }
    if (recentChanged) {
      _emittedRecentlySpokeKeys = Set<String>.unmodifiable(_recentlySpokeKeys);
    }
    state = VoiceActiveSpeakersState(
      speakingKeys: _emittedSpeakingKeys,
      recentlySpokeKeys: _emittedRecentlySpokeKeys,
    );
  }

  void _detachForDispose() {
    _detach(emitState: false);
  }

  void _detach({bool emitState = true}) {
    _debounceTimer?.cancel();
    _debounceTimer = null;
    _hasPendingEmit = false;
    _localVisualizerGeneration++;
    _localMicTrack = null;
    _localSpeaking = false;
    unawaited(_teardownLocalVisualizer());
    for (final Timer timer in _holdTimers.values) {
      timer.cancel();
    }
    _holdTimers.clear();
    _recentlySpokeKeys.clear();
    _remoteSpeakingKeys = const <String>{};
    _speakingKeys = <String>{};
    final EventsListener<RoomEvent>? listener = _listener;
    _listener = null;
    _attachedRoom = null;
    if (listener != null) {
      unawaited(listener.dispose());
    }
    final VoidCallback? meshListener = _meshListener;
    _meshListener = null;
    if (meshListener != null) {
      _attachedMesh?.removeListener(meshListener);
    }
    _attachedMesh = null;
    if (emitState) {
      _emit();
      return;
    }
    _emittedSpeakingKeys = const <String>{};
    _emittedRecentlySpokeKeys = const <String>{};
  }
}
