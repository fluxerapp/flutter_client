import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/notification_sound_cooldown.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class UserNotificationsSoundCooldownSection extends ConsumerWidget {
  const UserNotificationsSoundCooldownSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final bool enabled = ref.watch(
      notificationPreferencesProvider.select(
        (NotificationPreferencesState state) => state.soundCooldownEnabled,
      ),
    );
    final int minutes = ref.watch(
      notificationPreferencesProvider.select(
        (NotificationPreferencesState state) => state.soundCooldownMinutes,
      ),
    );
    final NotificationPreferences notifier = ref.read(
      notificationPreferencesProvider.notifier,
    );
    return FluxerSettingsSubsection(
      children: [
        FluxerSettingsSwitchItem(
          label: l10n.notificationsSoundCooldownLabel,
          description: l10n.notificationsSoundCooldownDescription,
          value: enabled,
          onChanged: (bool value) =>
              unawaited(notifier.setSoundCooldownEnabled(value: value)),
        ),
        FluxerSettingsCompactSelectRow<int>(
          label: l10n.notificationsSoundCooldownDurationLabel,
          value: minutes,
          enabled: enabled,
          controlWidth: FluxerSettingsSelectWidth.small,
          items: <FluxerSelectItem<int>>[
            for (final int option in kNotificationSoundCooldownMinuteOptions)
              FluxerSelectItem<int>(
                value: option,
                label: l10n.durationMinutes(option),
              ),
          ],
          onChanged: (int value) =>
              unawaited(notifier.setSoundCooldownMinutes(value)),
        ),
      ],
    );
  }
}
