import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/dm/domain/dm_channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/gifts/domain/recipient.dart';
import 'package:fluxer_app/features/members/domain/member.dart';

GiftRecipient giftRecipientFromMember(Member member) {
  return GiftRecipient(
    id: member.id,
    name: member.displayName,
    avatarUrl: FluxerMediaUrl.userAvatar(
      userId: member.id,
      hash: member.avatar,
    ),
    avatarColor: member.avatarColor,
  );
}

List<GiftRecipient> privateGiftRecipients({
  required DmViewState dms,
  required String? excludedUserId,
  String? channelId,
}) {
  final Map<String, GiftRecipient> byId = <String, GiftRecipient>{};
  void add(GiftRecipient recipient) {
    if (recipient.id.isEmpty || recipient.id == excludedUserId) {
      return;
    }
    byId.putIfAbsent(recipient.id, () => recipient);
  }

  for (final Friend friend in dms.friendsList) {
    if (friend.friendStatus != FriendStatus.accepted) {
      continue;
    }
    add(
      GiftRecipient(
        id: friend.id,
        name: friend.displayName,
        avatarUrl: FluxerMediaUrl.userAvatar(
          userId: friend.id,
          hash: friend.avatar,
        ),
        avatarColor: friend.avatarColor,
      ),
    );
  }
  for (final DmConversation dm in dms.conversations) {
    if (isDmChannelType(dm.type) && !dm.isBot && !dm.isSystem) {
      add(
        GiftRecipient(
          id: dm.recipientId,
          name: dm.recipientName,
          avatarUrl: FluxerMediaUrl.userAvatar(
            userId: dm.recipientId,
            hash: dm.recipientAvatar,
          ),
        ),
      );
    }
    if (dm.id == channelId) {
      for (final GroupMemberInfo member in dm.groupMembers) {
        add(
          GiftRecipient(
            id: member.id,
            name: member.name,
            avatarUrl: FluxerMediaUrl.userAvatar(
              userId: member.id,
              hash: member.avatar,
            ),
          ),
        );
      }
    }
  }
  return byId.values.toList()
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
}

List<GiftRecipient> filterGiftRecipients(
  List<GiftRecipient> recipients,
  String query,
) {
  final String needle = query.trim().toLowerCase();
  if (needle.isEmpty) {
    return recipients;
  }
  return recipients
      .where((recipient) => recipient.name.toLowerCase().contains(needle))
      .toList();
}
