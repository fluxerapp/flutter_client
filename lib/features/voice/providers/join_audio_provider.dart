import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/features/voice/domain/join_audio.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'join_audio_provider.g.dart';

@riverpod
JoinAudio joinAudio(Ref ref) {
  final (bool inVoice, String? connectionId) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) =>
          (s.isInVoice && s.channelId != null, s.activeConnectionId),
    ),
  );
  if (inVoice) {
    final VoiceState? self = connectionId == null
        ? null
        : ref.watch(voiceStateForConnectionProvider(connectionId));
    return (
      inVoice: true,
      muted: self?.selfMute ?? false,
      deafened: self?.selfDeaf ?? false,
    );
  }
  final LocalVoiceStateData local = ref.watch(localVoiceStateProvider);
  return (inVoice: false, muted: local.selfMute, deafened: local.selfDeaf);
}
