import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:permission_handler/permission_handler.dart';

typedef _SelfAudio = ({bool muted, bool deafened, bool canSpeak});

final _selfAudioProvider = Provider<_SelfAudio>((Ref ref) {
  final VoiceState? voice = ref.watch(activeSelfVoiceStateProvider);
  final LocalVoiceStateData local = ref.watch(localVoiceStateProvider);
  final bool deafened = voice?.selfDeaf ?? local.selfDeaf;
  return (
    muted: deafened || (voice?.selfMute ?? local.selfMute),
    deafened: deafened,
    canSpeak: voice == null || !(voice.mute || voice.deaf || voice.suppress),
  );
});

final pipMicrophoneAllowedProvider = FutureProvider<bool>((Ref ref) async {
  ref
    ..watch(appUiForegroundProvider)
    ..watch(_selfAudioProvider.select((_SelfAudio audio) => audio.muted));
  return isSystemPermissionGranted(
    SystemPermissionKind.microphone,
    await permissionForKind(SystemPermissionKind.microphone).status,
  );
});

final pipActionsProvider = Provider<List<NativePipAction>>((Ref ref) {
  final FluxerLocalizations l10n = ref.watch(appLocalizationsProvider);
  final _SelfAudio audio = ref.watch(_selfAudioProvider);
  final bool canUnmute =
      audio.canSpeak &&
      (ref.watch(pipMicrophoneAllowedProvider).value ?? false);
  return <NativePipAction>[
    if (canUnmute && audio.muted)
      NativePipAction(
        kind: NativePipActionKind.unmute,
        label: l10n.voiceControlUnmute,
      )
    else if (canUnmute)
      NativePipAction(
        kind: NativePipActionKind.mute,
        label: l10n.voiceControlMute,
      ),
    NativePipAction(
      kind: NativePipActionKind.disconnect,
      label: l10n.voiceControlDisconnect,
    ),
    if (audio.deafened)
      NativePipAction(
        kind: NativePipActionKind.undeafen,
        label: l10n.voiceControlUndeafen,
      )
    else
      NativePipAction(
        kind: NativePipActionKind.deafen,
        label: l10n.voiceControlDeafen,
      ),
  ];
});
