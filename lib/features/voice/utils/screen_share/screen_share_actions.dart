import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_picker.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/picker_modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/portal_setup.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_capability.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> startOrStopScreenShare(BuildContext context, WidgetRef ref) {
  // The gateway can lag behind both publication and teardown. While they
  // disagree, a second click must never start another capture.
  if ((ref.read(activeSelfVoiceStateProvider)?.selfStream ?? false) ||
      ref.read(voiceSessionProvider.notifier).hasLocalScreenShare()) {
    return stopScreenShare(context, ref);
  }
  return _startScreenShare(context, ref);
}

Future<void> _startScreenShare(BuildContext context, WidgetRef ref) async {
  if (usesScreenShareSourcePicker) {
    return showVoiceScreenSharePicker(context);
  }
  if (screenSharePortalPicksSource) {
    final VoiceSessionState before = ref.read(voiceSessionProvider);
    if (!before.isConnected || !before.isInVoice) {
      return;
    }
    final VoiceSettingsState? draft = await showPortalScreenShareSetup(
      context,
      settings: ref.read(voiceSettingsProvider),
    );
    if (draft == null || !context.mounted || !ref.context.mounted) {
      return;
    }
    final VoiceSessionState current = ref.read(voiceSessionProvider);
    if (!current.isConnected ||
        current.channelId != before.channelId ||
        current.guildId != before.guildId ||
        current.activeConnectionId != before.activeConnectionId ||
        !identical(current.liveKitRoom, before.liveKitRoom) ||
        !identical(current.mesh, before.mesh) ||
        ref.read(voiceSessionProvider.notifier).hasLocalScreenShare() ||
        (ref.read(activeSelfVoiceStateProvider)?.selfStream ?? false)) {
      return;
    }
    ref.read(voiceSettingsProvider.notifier).applyScreenShareSetup(draft);
  }
  return ref
      .read(voiceSessionProvider.notifier)
      .setSelfStream(
        enabled: true,
        screenShareNotificationText: FluxerLocalizations.of(
          context,
        ).voiceScreenShareNotificationText,
      );
}

Future<void> stopScreenShare(BuildContext context, WidgetRef ref) {
  return ref
      .read(voiceSessionProvider.notifier)
      .setSelfStream(
        enabled: false,
        screenShareNotificationText: FluxerLocalizations.of(
          context,
        ).voiceScreenShareNotificationText,
      );
}

Future<void> changeScreenShareSource(BuildContext context, WidgetRef ref) {
  if (!usesScreenShareSourcePicker ||
      !ref.read(voiceSessionProvider.notifier).hasLocalScreenShare()) {
    return Future<void>.value();
  }
  final ScreenShareSource? active = ref.read(activeScreenShareSourceProvider);
  return showVoiceScreenSharePicker(
    context,
    mode: ScreenSharePickerMode.change,
    initialTab: active == null
        ? ScreenSharePickerTab.entireScreen
        : ScreenSharePickerTab.forKind(active.kind),
  );
}
