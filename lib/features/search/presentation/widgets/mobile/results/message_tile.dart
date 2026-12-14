import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_preview_tile.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/presentation/sheets/message_actions.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchResultTile extends ConsumerWidget {
  const ChannelSearchResultTile({
    required this.entry,
    required this.searchChannelId,
    required this.labelled,
    required this.onOpen,
    required this.onDeleted,
    this.revealBlockedAuthor = false,
    super.key,
  });

  final MessageSearchResultEntry entry;
  final String searchChannelId;
  final bool labelled;
  final bool revealBlockedAuthor;
  final VoidCallback onOpen;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? channelName = entry.channelName;
    final bool otherChannel = entry.message.channelId != searchChannelId;
    return MessagePreviewTile(
      message: entry.message,
      flat: true,
      label: labelled && channelName != null && otherChannel
          ? '#$channelName'
          : null,
      guildId: entry.guildId,
      revealBlockedAuthor: revealBlockedAuthor,
      onTap: onOpen,
      onLongPress: () => unawaited(
        showSearchMessageActions(
          context,
          ref,
          entry: entry,
          searchChannelId: searchChannelId,
          onJump: onOpen,
          onDeleted: onDeleted,
        ),
      ),
    );
  }
}
