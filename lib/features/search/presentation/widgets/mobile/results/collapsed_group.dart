import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/blocked_message_groups.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_row.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchCollapsedGroup extends StatelessWidget {
  const ChannelSearchCollapsedGroup({
    required this.collapsed,
    required this.isRevealed,
    required this.onToggle,
    required this.tileBuilder,
    super.key,
  });

  final SearchResultCollapsedRow collapsed;
  final bool isRevealed;
  final VoidCallback onToggle;
  final Widget Function(MessageSearchResultEntry entry) tileBuilder;

  @override
  Widget build(BuildContext context) {
    final Map<String, MessageSearchResultEntry> byId =
        <String, MessageSearchResultEntry>{
          for (final MessageSearchResultEntry entry in collapsed.entries)
            entry.message.id: entry,
        };
    return BlockedMessageGroups(
      item: ChannelStreamItem(
        type: collapsed.type,
        groupKey: collapsed.key,
        messages: <Message>[
          for (final MessageSearchResultEntry entry in collapsed.entries)
            entry.message,
        ],
      ),
      isRevealed: isRevealed,
      onToggle: onToggle,
      messageBuilder: (Message message, Message? previous) =>
          tileBuilder(byId[message.id]!),
    );
  }
}
