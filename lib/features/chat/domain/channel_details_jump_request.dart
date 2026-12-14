import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';

class ChannelDetailsJumpRequest {
  const ChannelDetailsJumpRequest({
    required this.message,
    required this.guildId,
  }) : isSearchResult = false,
       searchDm = null;

  const ChannelDetailsJumpRequest.searchResult({
    required this.message,
    required this.guildId,
    this.searchDm,
  }) : isSearchResult = true;

  final Message message;
  final String? guildId;
  final bool isSearchResult;
  final DmConversation? searchDm;
}
