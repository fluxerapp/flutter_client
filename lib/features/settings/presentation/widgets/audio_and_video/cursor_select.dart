import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_cursor.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ScreenShareCursorSelect extends ConsumerWidget {
  const ScreenShareCursorSelect({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerSelect<ScreenShareCursor>(
      label: l10n.screenShareCursor,
      description: l10n.screenShareCursorDescription,
      value: ref.watch(
        voiceSettingsProvider.select((state) => state.screenShareCursor),
      ),
      items: <FluxerSelectItem<ScreenShareCursor>>[
        for (final ScreenShareCursor cursor in ScreenShareCursor.values)
          FluxerSelectItem<ScreenShareCursor>(
            value: cursor,
            label: switch (cursor) {
              ScreenShareCursor.automatic => l10n.screenShareCursorAutomatic,
              ScreenShareCursor.always => l10n.screenShareCursorAlways,
              ScreenShareCursor.never => l10n.screenShareCursorNever,
            },
          ),
      ],
      onChanged: (ScreenShareCursor cursor) => unawaited(
        ref.read(voiceSettingsProvider.notifier).setScreenShareCursor(cursor),
      ),
    );
  }
}
