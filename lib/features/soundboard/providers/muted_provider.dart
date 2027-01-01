import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/listener_prefs_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'muted_provider.g.dart';

@riverpod
bool soundboardMuted(Ref ref, String userId) {
  final bool? muted = ref.watch(
    soundboardListenerPrefsProvider.select(
      (SoundboardListenerPrefs prefs) => prefs.mutes[userId],
    ),
  );
  return muted ??
      ref.watch(
        voiceSettingsProvider.select(
          (VoiceSettingsState settings) =>
              settings.entranceSoundMutes[userId] ?? false,
        ),
      );
}
