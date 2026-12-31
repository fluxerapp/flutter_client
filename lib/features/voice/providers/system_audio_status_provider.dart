import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_voice/fluxer_voice.dart'
    show FluxerVoiceAudioSession, VoiceAudioSessionEvent;

typedef SystemAudioStatus = ({
  bool active,
  bool microphoneMuted,
  bool microphoneSilenced,
  bool externalCall,
});

final systemAudioStatusProvider =
    NotifierProvider<SystemAudioStatusNotifier, SystemAudioStatus>(
      SystemAudioStatusNotifier.new,
    );

class SystemAudioStatusNotifier extends Notifier<SystemAudioStatus> {
  static const SystemAudioStatus _kIdle = (
    active: false,
    microphoneMuted: false,
    microphoneSilenced: false,
    externalCall: false,
  );

  @override
  SystemAudioStatus build() {
    final bool inVoice = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
    );
    if (inVoice && defaultTargetPlatform == TargetPlatform.android) {
      final StreamSubscription<VoiceAudioSessionEvent> subscription =
          nativeVoiceAudioSessionEvents().listen(_apply);
      ref.onDispose(subscription.cancel);
      unawaited(refresh());
    }
    return _kIdle;
  }

  void _apply(VoiceAudioSessionEvent event) {
    state = event.active
        ? (
            active: true,
            microphoneMuted: event.microphoneMuted,
            microphoneSilenced: event.micSilenced,
            externalCall: event.externalCall,
          )
        : _kIdle;
  }

  Future<void> refresh() async {
    final Ref current = ref;
    try {
      final VoiceAudioSessionEvent event = await FluxerVoiceAudioSession
          .instance
          .state();
      if (current.mounted) {
        _apply(event);
      }
    } on Object catch (error) {
      talker.warning('[Voice] Could not read the system audio state: $error');
    }
  }
}
