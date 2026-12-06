import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/stage_items.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

Future<void> showVoiceStageAudienceMenu(
  BuildContext context,
  WidgetRef ref, {
  required String guildId,
  required String channelId,
  required StageAudienceRow row,
  required bool isSelf,
  required Offset position,
}) {
  return FluxerActionMenu.showReactive(
    context,
    position: position,
    sheetTitle: row.displayName,
    builder: (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      return fluxerMenuGroups(<List<Widget>>[
        buildVoiceStageMenuItems(
          l10n,
          menuRef,
          hostRef: ref,
          close: close,
          guildId: guildId,
          channelId: channelId,
          userId: row.userId,
          role: row.role,
          isSelf: isSelf,
          name: row.displayName,
        ),
        <Widget>[
          FluxerMenuItem(
            label: l10n.dmViewProfile,
            icon: PhosphorIconsFill.userCircle,
            onPressed: () {
              close();
              if (context.mounted) {
                unawaited(
                  FluxerUserProfileSheet.show(
                    context,
                    userId: row.userId,
                    guildId: guildId,
                  ),
                );
              }
            },
          ),
        ],
      ]);
    },
  );
}
