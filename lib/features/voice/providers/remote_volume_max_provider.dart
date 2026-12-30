import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';

final remoteVolumeMaxProvider = Provider<int>(
  (Ref ref) =>
      ref.watch(
        voiceSessionProvider.select((VoiceSessionState s) => s.engine != null),
      )
      ? kMaxEngineVolumePercent
      : kMaxVoiceVolumePercent,
);
