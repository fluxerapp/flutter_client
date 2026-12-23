import 'dart:async';

import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'participant_volume_provider.g.dart';

@Riverpod()
class VoiceParticipantVolume extends _$VoiceParticipantVolume {
  @override
  Map<String, int> build() {
    ref.listen<VoiceSettingsState>(voiceSettingsProvider, (
      VoiceSettingsState? _,
      VoiceSettingsState next,
    ) {
      state = next.participantVolumes;
    });
    return ref.read(voiceSettingsProvider).participantVolumes;
  }

  Future<void> setVolume(String userId, int percent) async {
    final VoiceSession session = ref.read(voiceSessionProvider.notifier);
    await ref
        .read(voiceSettingsProvider.notifier)
        .setParticipantVolume(userId, percent);
    await session.applyParticipantVolume(userId);
  }

  Future<void> setMuted(String userId, {required bool muted}) async {
    final VoiceSession session = ref.read(voiceSessionProvider.notifier);
    await ref
        .read(voiceSettingsProvider.notifier)
        .setParticipantLocalMuted(userId, muted: muted);
    await session.applyParticipantVolume(userId);
  }
}
