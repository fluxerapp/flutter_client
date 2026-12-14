import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/timestamp/timestamp_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageEditedLabel extends StatelessWidget {
  const MessageEditedLabel({super.key, required this.msg});

  final Message msg;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Widget label = DefaultTextStyle(
      style: context.textStyles.smallText.copyWith(
        color: context.colors.textChatMuted,
        fontSize: 10,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(padding: EdgeInsets.only(bottom: 2), child: Text(' ')),
          Text(l10n.chatMessageEdited),
        ],
      ),
    );
    final DateTime? editedTimestamp = msg.editedTimestamp;
    if (editedTimestamp == null) {
      return label;
    }
    return MessageTimestampTooltip(
      timestamp: editedTimestamp,
      showDelay: null,
      child: label,
    );
  }
}
