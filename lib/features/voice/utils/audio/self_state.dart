import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceSelfAudioState {
  const VoiceSelfAudioState({
    required this.selfMute,
    required this.selfDeaf,
    required this.guildMute,
    required this.guildDeaf,
    required this.permissionMuted,
  });

  final bool selfMute;
  final bool selfDeaf;
  final bool guildMute;
  final bool guildDeaf;
  final bool permissionMuted;

  bool get muteLocked => guildMute || guildDeaf || permissionMuted;
  bool get effectiveDeaf => selfDeaf || guildDeaf;
  bool get hardMuted => effectiveDeaf || muteLocked;
}

VoiceSelfAudioState watchVoiceSelfAudioState(WidgetRef ref) {
  final VoiceState? voice = ref.watch(activeSelfVoiceStateProvider);
  if (voice == null) {
    final local = ref.watch(localVoiceStateProvider);
    return VoiceSelfAudioState(
      selfMute: local.selfMute,
      selfDeaf: local.selfDeaf,
      guildMute: false,
      guildDeaf: false,
      permissionMuted: false,
    );
  }
  return VoiceSelfAudioState(
    selfMute: voice.selfMute,
    selfDeaf: voice.selfDeaf,
    guildMute: voice.mute,
    guildDeaf: voice.deaf,
    permissionMuted: voice.suppress && !voice.mute,
  );
}
