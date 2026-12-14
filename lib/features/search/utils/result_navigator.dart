import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';

Future<void> openSearchResultMessage({
  required ProviderContainer container,
  required Message message,
  String? guildId,
  DmConversation? dm,
  BuildContext? context,
  bool dismissCoveringPages = false,
}) async {
  final String? resolvedGuildId = await _resolveGuildId(
    container,
    channelId: message.channelId,
    guildId: guildId,
  );
  if (resolvedGuildId == null &&
      !await _ensureDmChannelReady(container, message.channelId, dm)) {
    await showSearchResultOpenFailedModal(
      context != null && context.mounted ? context : null,
    );
    return;
  }
  await container
      .read(fluxerDatabaseProvider)
      .messageDao
      .upsertMessage(message.toCompanion());
  await navigateToChannelJumpLink(
    container: container,
    context: context != null && context.mounted ? context : null,
    dismissCoveringPages: dismissCoveringPages,
    link: MessageJumpLink(
      scope: resolvedGuildId ?? '@me',
      channelId: message.channelId,
      messageId: message.id,
    ),
    onAccessDenied: () => showSearchResultOpenFailedModal(context),
  );
}

Future<bool> openSearchResultChannel({
  required ProviderContainer container,
  required String channelId,
  String? guildId,
  DmConversation? dm,
  BuildContext? context,
}) async {
  final String? resolvedGuildId = await _resolveGuildId(
    container,
    channelId: channelId,
    guildId: guildId,
  );
  if (resolvedGuildId == null &&
      !await _ensureDmChannelReady(container, channelId, dm)) {
    await showSearchResultOpenFailedModal(
      context != null && context.mounted ? context : null,
    );
    return false;
  }
  bool denied = false;
  await navigateToChannelJumpLink(
    container: container,
    context: context != null && context.mounted ? context : null,
    link: ChannelJumpLink(
      scope: resolvedGuildId ?? '@me',
      channelId: channelId,
    ),
    onAccessDenied: () {
      denied = true;
      return showSearchResultOpenFailedModal(context);
    },
  );
  return !denied;
}

Future<void> showSearchResultOpenFailedModal(BuildContext? context) async {
  final BuildContext? target = context != null && context.mounted
      ? context
      : rootNavigatorKey.currentContext;
  if (target == null || !target.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(target);
  await showErrorDialog(
    target,
    title: l10n.channelSearchOpenFailedTitle,
    body: l10n.channelSearchOpenFailedBody,
  );
}

Future<String?> _resolveGuildId(
  ProviderContainer container, {
  required String channelId,
  required String? guildId,
}) async {
  final String? trimmed = guildId?.trim();
  if (trimmed != null && trimmed.isNotEmpty) {
    return trimmed;
  }
  final db.Channel? row = await container
      .read(fluxerDatabaseProvider)
      .channelDao
      .getChannelById(channelId);
  final String? stored = row?.guildId;
  return stored == null || stored.isEmpty ? null : stored;
}

Future<bool> _ensureDmChannelReady(
  ProviderContainer container,
  String channelId,
  DmConversation? dm,
) async {
  final db.DmChannel? row = await container
      .read(fluxerDatabaseProvider)
      .dmChannelDao
      .getDmChannelById(channelId);
  if (row != null) {
    return true;
  }
  if (dm == null || !isDmChannelType(dm.type) || dm.recipientId.isEmpty) {
    return false;
  }
  try {
    final String reopened = await container
        .read(dmRepositoryProvider)
        .ensureDmChannel(dm.recipientId);
    return reopened == channelId;
  } on Object catch (error, stackTrace) {
    talker.error('[SearchResult] reopen DM failed: $error', error, stackTrace);
    return false;
  }
}
