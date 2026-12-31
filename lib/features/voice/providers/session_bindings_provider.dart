import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart';
import 'package:fluxer_app/features/voice/services/afk_mover.dart';
import 'package:fluxer_app/features/voice/services/blocked_microphone_notice.dart';
import 'package:fluxer_app/features/voice/services/call_audio_holder.dart';
import 'package:fluxer_app/features/voice/services/microphone_session_link.dart';
import 'package:fluxer_app/features/voice/services/minimized_window_notice.dart';
import 'package:fluxer_app/features/voice/services/muted_speech_reminder.dart';
import 'package:fluxer_app/features/voice/services/stream_preview_uploader.dart';
import 'package:fluxer_app/features/voice/services/system_microphone_mute.dart';
import 'package:fluxer_app/features/voice/services/viewer_sounds.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';

final sessionBindingsProvider = Provider<void>((Ref ref) {
  final ProviderContainer container = ref.container;
  final List<ProviderSubscription<Object?>> subscriptions =
      <ProviderSubscription<Object?>>[
        container.listen<void>(stageSessionEffectsProvider, (_, _) {}),
        container.listen<void>(mutedSpeechReminderProvider, (_, _) {}),
        container.listen<void>(callAudioHolderProvider, (_, _) {}),
        container.listen<void>(systemMicrophoneMuteProvider, (_, _) {}),
        container.listen<void>(blockedMicrophoneNoticeProvider, (_, _) {}),
        container.listen<void>(microphoneSessionLinkProvider, (_, _) {}),
        container.listen<bool>(expectsEngineProvider, (_, _) {}),
        container.listen<VoiceActivityGateConfig>(
          voiceActivityGateControllerProvider,
          (_, _) {},
        ),
      ];
  ref
    ..onDispose(() {
      for (final ProviderSubscription<Object?> subscription in subscriptions) {
        subscription.close();
      }
    })
    ..read(viewerStreamCoordinatorProvider)
    ..read(viewerSoundsProvider)
    ..read(afkMoverProvider)
    ..read(minimizedWindowNoticeProvider)
    ..read(streamPreviewUploaderProvider);
});
