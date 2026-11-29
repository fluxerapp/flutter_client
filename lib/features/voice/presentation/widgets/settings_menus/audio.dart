import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/domain/settings_menu_target.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/input_profile_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/volume_items.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/self_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showVoiceAudioSettingsMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
}) {
  unawaited(ref.read(voiceMediaDevicesProvider.notifier).refresh());
  return FluxerActionMenu.showReactive(
    context,
    position: position,
    sheetTitle: FluxerLocalizations.of(context).voicePanelSettingsSectionTitle,
    builder:
        (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) =>
            buildVoiceAudioSettingsItems(
              FluxerLocalizations.of(menuContext),
              menuRef,
              hostContext: context,
              hostRef: ref,
              close: close,
            ),
  );
}

List<Widget> buildVoiceAudioSettingsItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required WidgetRef hostRef,
  required VoidCallback close,
}) {
  final VoiceSelfAudioState audio = watchVoiceSelfAudioState(ref);
  final KeybindPreferencesState keybinds = ref.watch(
    keybindPreferencesProvider,
  );
  final bool isPushToTalk = keybinds.isPushToTalk;
  final bool hasPushToTalkKey =
      keybinds.primaryFor(KeybindAction.voicePushToTalk)?.isActive ?? false;
  void openAudioSettings() => unawaited(
    openVoiceVideoSettings(
      hostContext,
      hostRef,
      target: VoiceSettingsMenuTarget.audio,
    ),
  );
  return fluxerMenuGroups(<List<Widget>>[
    <Widget>[
      voiceDeviceSubmenuItem(l10n, ref, VoiceMenuDeviceKind.input),
      voiceInputProfileSubmenuItem(l10n, ref),
      voiceDeviceSubmenuItem(l10n, ref, VoiceMenuDeviceKind.output),
    ],
    <Widget>[
      voiceInputVolumeItem(l10n, ref),
      voiceInputLevelItem(),
      voiceOutputVolumeItem(l10n, ref),
    ],
    <Widget>[
      FluxerMenuCheckboxItem(
        label: l10n.audioAndVideoPushToTalkLabel,
        isChecked: isPushToTalk,
        onPressed: () {
          final bool enable = !isPushToTalk;
          unawaited(
            ref
                .read(keybindPreferencesProvider.notifier)
                .setTransmitMode(
                  enable
                      ? VoiceTransmitMode.pushToTalk
                      : VoiceTransmitMode.voiceActivity,
                ),
          );
          if (enable && !hasPushToTalkKey) {
            close();
            openAudioSettings();
          }
        },
      ),
      FluxerMenuCheckboxItem(
        label: audio.guildDeaf
            ? l10n.voiceDeafenedByModerators
            : l10n.voiceControlDeafen,
        isChecked: audio.effectiveDeaf,
        enabled: !audio.guildDeaf,
        onPressed: () => unawaited(
          ref.read(voiceSessionProvider.notifier).toggleSelfDeafen(),
        ),
      ),
      voiceSettingsMenuItem(
        l10n,
        close: close,
        onOpen: openAudioSettings,
        target: VoiceSettingsMenuTarget.audio,
      ),
    ],
  ]);
}
