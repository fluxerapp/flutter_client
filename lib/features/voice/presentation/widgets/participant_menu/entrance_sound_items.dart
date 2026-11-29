import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/volume_items.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Widget voiceEntranceSoundSubmenuItem(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required String userId,
}) {
  final (bool muted, int volume) = ref.watch(
    voiceSettingsProvider.select(
      (VoiceSettingsState s) => (
        s.entranceSoundMutes[userId] ?? false,
        s.entranceSoundVolumes[userId] ?? kDefaultVoiceVolumePercent,
      ),
    ),
  );
  final VoiceSettings notifier = ref.read(voiceSettingsProvider.notifier);
  return FluxerMenuSubmenuItem(
    label: l10n.entranceSoundSectionTitle,
    submenuBuilder: (BuildContext _) => <Widget>[
      FluxerMenuCheckboxItem(
        label: l10n.voiceMenuMuteEntranceSound,
        isChecked: muted,
        onPressed: () =>
            unawaited(notifier.setEntranceSoundMuted(userId, muted: !muted)),
      ),
      voiceVolumeSliderItem(
        label: l10n.voiceMenuEntranceSoundVolume,
        value: volume,
        enabled: !muted,
        onChanged: (int next) =>
            unawaited(notifier.setEntranceSoundVolume(userId, next)),
      ),
    ],
  );
}
