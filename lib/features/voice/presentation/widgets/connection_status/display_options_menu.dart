import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> showConnectionDisplayOptions(
  BuildContext context,
  WidgetRef ref,
  Offset position,
) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
  final VoiceSettings notifier = ref.read(voiceSettingsProvider.notifier);
  final bool desktop = usesDesktopPointerUi(context);
  Widget option(String label, VoidCallback onPressed, {required bool isOn}) =>
      desktop
      ? FluxerMenuCheckboxItem(
          label: label,
          isChecked: isOn,
          onPressed: onPressed,
        )
      : FluxerMenuRadioItem(
          label: label,
          isSelected: isOn,
          onPressed: onPressed,
        );
  return FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
      option(
        l10n.voiceShowCallAvatars,
        isOn: settings.showVoiceConnectionAvatarStack,
        () {
          close();
          unawaited(
            notifier.setShowVoiceConnectionAvatarStack(
              value: !settings.showVoiceConnectionAvatarStack,
            ),
          );
        },
      ),
      option(
        l10n.voiceShowConnectionId,
        isOn: settings.showVoiceConnectionId,
        () {
          close();
          unawaited(
            notifier.setShowVoiceConnectionId(
              value: !settings.showVoiceConnectionId,
            ),
          );
        },
      ),
    ],
  );
}
