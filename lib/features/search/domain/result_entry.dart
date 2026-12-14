import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';

class MessageSearchResultEntry {
  const MessageSearchResultEntry({
    required this.message,
    this.guildId,
    this.channelName,
    this.dm,
  });

  final Message message;
  final String? guildId;
  final String? channelName;
  final DmConversation? dm;
}
