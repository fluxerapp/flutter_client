import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/blocked_message_groups.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchBlockedGroup extends StatelessWidget {
  const ChannelSearchBlockedGroup({
    required this.groupKey,
    required this.type,
    required this.entries,
    required this.isRevealed,
    required this.onToggle,
    required this.entryBuilder,
    super.key,
  });

  static const double _kGap = 8;
  static const double _kRadius = 6;

  final String groupKey;
  final ChannelStreamType type;
  final List<MessageSearchResultEntry> entries;
  final bool isRevealed;
  final VoidCallback onToggle;
  final Widget Function(MessageSearchResultEntry entry) entryBuilder;

  @override
  Widget build(BuildContext context) {
    final Map<String, MessageSearchResultEntry> byId =
        <String, MessageSearchResultEntry>{
          for (final MessageSearchResultEntry entry in entries)
            entry.message.id: entry,
        };
    final BorderRadius radius = BorderRadius.circular(_kRadius);
    return Padding(
      padding: const EdgeInsets.only(bottom: _kGap),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: context.colors.backgroundHeaderSecondary),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: BlockedMessageGroups(
            item: ChannelStreamItem(
              type: type,
              groupKey: groupKey,
              messages: <Message>[
                for (final MessageSearchResultEntry entry in entries)
                  entry.message,
              ],
            ),
            isRevealed: isRevealed,
            onToggle: onToggle,
            messageBuilder: (Message message, Message? previous) =>
                entryBuilder(byId[message.id]!),
          ),
        ),
      ),
    );
  }
}
