import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

String voiceInputProfileLabel(
  FluxerLocalizations l10n,
  VoiceProcessingMode mode,
) {
  return switch (mode) {
    VoiceProcessingMode.voice => l10n.audioAndVideoFocusedVoiceLabel,
    VoiceProcessingMode.studio => l10n.audioAndVideoDirectInputLabel,
    VoiceProcessingMode.custom => l10n.audioAndVideoCustomProfileLabel,
  };
}

Widget voiceInputProfileSubmenuItem(FluxerLocalizations l10n, WidgetRef ref) {
  final VoiceProcessingMode current = ref.watch(
    voiceSettingsProvider.select(
      (VoiceSettingsState s) => s.voiceProcessingMode,
    ),
  );
  return FluxerMenuSubmenuItem(
    label: l10n.voiceMenuInputProfile,
    hint: voiceInputProfileLabel(l10n, current),
    submenuBuilder: (BuildContext _) => <Widget>[
      for (final VoiceProcessingMode mode in VoiceProcessingMode.values)
        FluxerMenuRadioItem(
          label: voiceInputProfileLabel(l10n, mode),
          isSelected: mode == current,
          onPressed: () => unawaited(
            ref
                .read(voiceSettingsProvider.notifier)
                .setVoiceProcessingMode(mode),
          ),
        ),
    ],
  );
}
