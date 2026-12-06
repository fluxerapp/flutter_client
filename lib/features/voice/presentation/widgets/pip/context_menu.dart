import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Future<void> showVoicePipContextMenu(
  WidgetRef ref, {
  required Offset position,
}) {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return Future<void>.value();
  }
  return FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      return <Widget>[
        FluxerMenuItem(
          label: l10n.voicePipDisableScreenSharePopouts,
          icon: PhosphorIconsFill.browsers,
          onPressed: () {
            close();
            if (!context.mounted) {
              return;
            }
            unawaited(
              FluxerConfirmModal.show(
                context,
                title: l10n.voicePipDisableScreenSharePopoutsTitle,
                description: l10n.voicePipDisableScreenSharePopoutsDescription(
                  l10n.userSettingsNavAudioAndVideo,
                ),
                confirmLabel: l10n.voicePipDisableScreenSharePopoutsConfirm,
                onConfirm: () => unawaited(
                  ref
                      .read(voiceSettingsProvider.notifier)
                      .setDisableScreenSharePip(value: true),
                ),
              ),
            );
          },
        ),
      ];
    },
  );
}
