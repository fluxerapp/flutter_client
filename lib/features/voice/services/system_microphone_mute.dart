import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/system_audio_status_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice/fluxer_voice.dart' show FluxerVoiceAudioSession;

final systemMicrophoneMuteProvider = Provider<void>((Ref ref) {
  final _Follower follower = _Follower(ref);
  ref
    ..listen<SystemAudioStatus>(
      systemAudioStatusProvider,
      (_, _) => follower.sync(),
    )
    ..listen<bool>(audioHoldProvider, (_, _) => follower.sync())
    ..listen<bool?>(
      activeSelfVoiceStateProvider.select((VoiceState? s) => s?.selfMute),
      (bool? previous, bool? next) {
        if ((previous ?? false) && next == false) {
          follower.onUnmuted();
        }
      },
    );
});

class _Follower {
  _Follower(this._ref);

  final Ref _ref;
  bool _systemMuted = false;
  bool _mutedBySystem = false;
  bool _isUnmuting = false;

  bool get _isOnThePhone =>
      _ref.read(audioHoldProvider) ||
      _ref.read(systemAudioStatusProvider).externalCall;

  void sync() {
    final SystemAudioStatus status = _ref.read(systemAudioStatusProvider);
    if (!status.active) {
      _systemMuted = false;
      _mutedBySystem = false;
      _isUnmuting = false;
      return;
    }
    if (_isOnThePhone) {
      _mutedBySystem = false;
      return;
    }
    if (status.microphoneMuted == _systemMuted) {
      return;
    }
    _systemMuted = status.microphoneMuted;
    final VoiceState? voice = _ref.read(activeSelfVoiceStateProvider);
    _isUnmuting = false;
    if (_systemMuted) {
      final bool alreadyMuted =
          (voice?.selfMute ?? false) ||
          _ref.read(localVoiceStateProvider).selfMute;
      _mutedBySystem = !alreadyMuted;
      unawaited(_setSelfMute(isMuted: true));
      return;
    }
    final bool shouldUnmute =
        _mutedBySystem &&
        !(voice?.selfDeaf ?? false) &&
        !(voice?.suppress ?? false);
    _mutedBySystem = false;
    if (shouldUnmute) {
      _isUnmuting = true;
      unawaited(_setSelfMute(isMuted: false));
    }
  }

  void onUnmuted() {
    _mutedBySystem = false;
    if (_isUnmuting) {
      _isUnmuting = false;
    } else if (!_isOnThePhone && _ref.read(systemAudioStatusProvider).active) {
      unawaited(_clearSystemMute());
    }
  }

  Future<void> _setSelfMute({required bool isMuted}) async {
    try {
      await _ref
          .read(voiceSessionProvider.notifier)
          .setSelfMute(isMuted: isMuted, playSound: true);
    } on Object catch (error) {
      talker.warning('[Voice] Could not follow the system mute: $error');
    }
  }

  Future<void> _clearSystemMute() async {
    try {
      await FluxerVoiceAudioSession.instance.clearMicrophoneMute();
    } on Object catch (error) {
      talker.warning('[Voice] Could not clear the system mute: $error');
    }
  }
}
