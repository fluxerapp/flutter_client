import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_dart/gateway.dart';

final Provider<LocalStreams>
localStreamsProvider = Provider.autoDispose<LocalStreams>((Ref ref) {
  final (bool camera, bool screen) = ref.watch(
    activeSelfVoiceStateProvider.select(
      (VoiceState? self) =>
          (self?.selfVideo ?? false, self?.selfStream ?? false),
    ),
  );
  if (!screen) {
    return LocalStreams(camera: camera);
  }
  final EngineTransport? engine = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.engine),
  );
  if (engine != null) {
    engine.streams.addListener(ref.invalidateSelf);
    ref.onDispose(() => engine.streams.removeListener(ref.invalidateSelf));
  }
  final bool muted = ref.watch(
    voiceSettingsProvider.select((VoiceSettingsState s) => s.shareAudioMuted),
  );
  final ScreenShareSource? source = ref.watch(activeScreenShareSourceProvider);
  final bool hidesName = ref.watch(
    streamerModeProvider.select(
      (StreamerModeState s) => s.shouldHidePersonalInformation,
    ),
  );
  final String? name = source?.name.trim();
  return LocalStreams(
    camera: camera,
    screen: true,
    audio: !(engine?.sharesAudio ?? false)
        ? StreamAudio.none
        : muted
        ? StreamAudio.muted
        : StreamAudio.shared,
    source: source?.kind == ScreenShareSourceKind.window
        ? StreamSource.window
        : StreamSource.screen,
    sourceName: hidesName || name == null || name.isEmpty ? null : name,
  );
});
