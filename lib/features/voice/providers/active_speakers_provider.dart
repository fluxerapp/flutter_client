import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_speakers_provider.g.dart';

const Duration _kRecentlySpokeHold = Duration(milliseconds: 4500);

const Duration _kSpeakerDebounce = Duration(milliseconds: 100);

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
  EventsListener<RoomEvent>? _listener;
  Room? _attachedRoom;
  VoiceTransport? _attachedTransport;
  VoidCallback? _transportListener;
  final Map<String, Timer> _holdTimers = <String, Timer>{};
  Set<String> _speakingKeys = <String>{};
  final Set<String> _recentlySpokeKeys = <String>{};
  Timer? _debounceTimer;
  bool _hasPendingEmit = false;
  Set<String> _emittedSpeakingKeys = const <String>{};
  Set<String> _emittedRecentlySpokeKeys = const <String>{};

  @override
  VoiceActiveSpeakersState build() {
    final (Room? room, VoiceTransport? transport) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (s.liveKitRoom, s.transport),
      ),
    );
    ref.onDispose(_detachForDispose);
    _attachTo(room, transport);
    return const VoiceActiveSpeakersState();
  }

  void _attachTo(Room? room, VoiceTransport? transport) {
    if (identical(_attachedRoom, room) &&
        identical(_attachedTransport, transport)) {
      return;
    }
    _detach();
    if (transport != null) {
      _attachedTransport = transport;
      void listener() => _handleSpeakingKeys(transport.speakingKeys);
      _transportListener = listener;
      transport.addListener(listener);
      listener();
      return;
    }
    if (room == null) {
      return;
    }
    _attachedRoom = room;
    final EventsListener<RoomEvent> listener = room.createListener();
    _listener = listener;
    listener.on<ActiveSpeakersChangedEvent>((ActiveSpeakersChangedEvent event) {
      _handleSpeakers(event.speakers);
    });
    _handleSpeakers(room.activeSpeakers);
  }

  void _handleSpeakers(List<Participant> speakers) {
    _handleSpeakingKeys(<String>{
      for (final Participant speaker in speakers) ...<String>[
        speaker.identity,
        speaker.sid,
      ],
    });
  }

  void _handleSpeakingKeys(Set<String> next) {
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
    _scheduleEmit();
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
    for (final Timer timer in _holdTimers.values) {
      timer.cancel();
    }
    _holdTimers.clear();
    _recentlySpokeKeys.clear();
    _speakingKeys = <String>{};
    final EventsListener<RoomEvent>? listener = _listener;
    _listener = null;
    _attachedRoom = null;
    if (listener != null) {
      unawaited(listener.dispose());
    }
    final VoidCallback? transportListener = _transportListener;
    _transportListener = null;
    if (transportListener != null) {
      _attachedTransport?.removeListener(transportListener);
    }
    _attachedTransport = null;
    if (emitState) {
      _emit();
      return;
    }
    _emittedSpeakingKeys = const <String>{};
    _emittedRecentlySpokeKeys = const <String>{};
  }
}
