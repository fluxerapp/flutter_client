import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/profile/presentation/menus/show_user_menu.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

class MessageAuthorMenuTarget {
  const MessageAuthorMenuTarget({
    required this.userId,
    required this.channelId,
    this.guildId,
    this.webhookId,
    this.message,
  });

  final String userId;
  final String channelId;
  final String? guildId;
  final String? webhookId;
  final Message? message;

  bool get isWebhook => webhookId != null && webhookId!.isNotEmpty;
}

bool insertMessageAuthorMention(WidgetRef ref, MessageAuthorMenuTarget target) {
  if (target.isWebhook || target.userId.isEmpty) {
    return false;
  }
  return ref
      .read(composerFocusCoordinatorProvider)
      .insertUserMention(target.userId);
}

Future<void> showMessageAuthorContextMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
  required MessageAuthorMenuTarget target,
}) async {
  if (target.isWebhook) {
    await _showWebhookMenu(context, position: position, target: target);
    return;
  }
  await showUserMenu(
    context,
    ref,
    position: position,
    userId: target.userId,
    guildId: target.guildId,
    channelId: target.channelId,
    message: target.message,
  );
}

Future<void> _showWebhookMenu(
  BuildContext context, {
  required Offset position,
  required MessageAuthorMenuTarget target,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
      FluxerMenuItem(
        label: l10n.messageAuthorMenuCopyWebhookId,
        icon: PhosphorIconsFill.identificationCard,
        onPressed: () {
          close();
          unawaited(
            copyToClipboard(context: menuContext, value: target.webhookId!),
          );
        },
      ),
    ],
  );
}
