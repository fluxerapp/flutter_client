import 'dart:convert';

import 'package:flutter/foundation.dart' show immutable;

import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/poll_result.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/utils/group_dm_display_name.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';

@immutable
class GroupMemberInfo {
  final String id;
  final String? avatar;
  final String name;

  const GroupMemberInfo({required this.id, required this.name, this.avatar});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GroupMemberInfo &&
          other.id == id &&
          other.avatar == avatar &&
          other.name == name;

  @override
  int get hashCode => Object.hash(id, avatar, name);
}

class DmConversation {
  final String id;
  final int type;
  final String recipientId;
  final String recipientName;
  final String? recipientUsername;
  final String? recipientDiscriminator;
  final String? recipientAvatar;
  final String recipientStatus;
  final String? name;
  final String? icon;
  final String? ownerId;
  final int recipientCount;
  final String lastMessage;
  final String? lastMessageId;
  final int lastMessageType;
  final bool lastMessageHasAttachments;
  final String? lastMessagePollQuestion;
  final String? lastMessageAuthorId;
  final String? lastMessageAuthorName;
  final String? lastMessageMentionedUserId;
  final String? lastMessageMentionedUserName;
  final DateTime lastMessageTime;
  final int unreadCount;
  final bool isBot;
  final bool isSystem;
  final List<GroupMemberInfo> groupMembers;

  final Map<String, String> channelNicks;

  final List<String> remoteRecipientIds;

  const DmConversation({
    required this.id,
    required this.type,
    required this.recipientId,
    required this.recipientName,
    required this.lastMessage,
    required this.lastMessageTime,
    this.lastMessageId,
    this.lastMessageType = 0,
    this.lastMessageHasAttachments = false,
    this.lastMessagePollQuestion,
    this.recipientUsername,
    this.recipientDiscriminator,
    this.lastMessageAuthorId,
    this.lastMessageAuthorName,
    this.lastMessageMentionedUserId,
    this.lastMessageMentionedUserName,
    this.name,
    this.icon,
    this.ownerId,
    this.recipientAvatar,
    this.recipientStatus = 'offline',
    this.recipientCount = 2,
    this.unreadCount = 0,
    this.isBot = false,
    this.isSystem = false,
    this.groupMembers = const [],
    this.channelNicks = const {},
    this.remoteRecipientIds = const [],
  });

  DmConversation withUnreadCount(int count) {
    if (count == unreadCount) {
      return this;
    }
    return DmConversation(
      id: id,
      type: type,
      recipientId: recipientId,
      recipientName: recipientName,
      recipientUsername: recipientUsername,
      recipientDiscriminator: recipientDiscriminator,
      recipientAvatar: recipientAvatar,
      recipientStatus: recipientStatus,
      name: name,
      icon: icon,
      ownerId: ownerId,
      recipientCount: recipientCount,
      lastMessage: lastMessage,
      lastMessageId: lastMessageId,
      lastMessageType: lastMessageType,
      lastMessageHasAttachments: lastMessageHasAttachments,
      lastMessagePollQuestion: lastMessagePollQuestion,
      lastMessageAuthorId: lastMessageAuthorId,
      lastMessageAuthorName: lastMessageAuthorName,
      lastMessageMentionedUserId: lastMessageMentionedUserId,
      lastMessageMentionedUserName: lastMessageMentionedUserName,
      lastMessageTime: lastMessageTime,
      unreadCount: count,
      isBot: isBot,
      isSystem: isSystem,
      groupMembers: groupMembers,
      channelNicks: channelNicks,
      remoteRecipientIds: remoteRecipientIds,
    );
  }

  bool get isGroup => isDmGroupType(type);

  bool get isPersonalNotes => isDmPersonalNotesType(type);

  String get rawDisplayName {
    if (isPersonalNotes) {
      return 'Personal Notes';
    }
    if (isGroup) {
      return name ?? 'Group DM';
    }
    return recipientName;
  }

  String displayNameWith(
    String? friendNickname, {
    FluxerLocalizations? l10n,
    String? currentUserId,
    String? currentUserDisplayName,
  }) {
    if (isPersonalNotes) {
      return l10n?.personalNotesTitle ?? rawDisplayName;
    }
    if (isGroup) {
      if (l10n != null) {
        return resolveGroupDmDisplayName(
          dm: this,
          l10n: l10n,
          currentUserId: currentUserId,
          currentUserDisplayName: currentUserDisplayName,
        );
      }
      return rawDisplayName;
    }
    return resolveDisplayName(
      friendNickname: friendNickname,
      username: rawDisplayName,
    );
  }

  String? recipientTag({required bool uniqueUsernames}) {
    final String? username = recipientUsername;
    if (username == null || username.isEmpty) {
      return null;
    }
    final String? discriminator = recipientDiscriminator;
    if (discriminator == null || discriminator.isEmpty) {
      return username;
    }
    return formatUserTag(
      username,
      discriminator,
      uniqueUsernames: uniqueUsernames,
      bot: isBot,
    );
  }

  int get memberCount => recipientCount;

  String get lastMessageInlineContent =>
      lastMessage.replaceAll('\n', ' ').trim();

  factory DmConversation.fromRow(
    db.DmChannel row,
    db.User? recipient, {
    db.Message? cachedLastMessage,
    db.User? lastMessageAuthor,
    db.User? lastMessageMentionedUser,
    List<GroupMemberInfo> groupMembers = const [],
    Map<String, String> channelNicks = const {},
    List<String> remoteRecipientIds = const [],
    int? unreadCount,
    String productName = InstanceConstants.defaultProductName,
  }) {
    final String rawRecipientName =
        recipient?.globalName ?? recipient?.username ?? 'Unknown';
    return DmConversation(
      id: row.id,
      type: row.type,
      recipientId: row.recipientId,
      recipientName: resolveSystemBotDisplayName(
        userId: row.recipientId,
        fallbackName: rawRecipientName,
        productName: productName,
      ),
      recipientUsername: recipient?.username,
      recipientDiscriminator: recipient?.discriminator,
      recipientAvatar: recipient?.avatar,
      recipientStatus: recipient?.status ?? 'offline',
      name: row.name,
      icon: row.icon,
      ownerId: row.ownerId,
      recipientCount: row.recipientCount,
      isBot: recipient?.bot ?? false,
      isSystem: recipient?.system ?? false,
      lastMessage: cachedLastMessage?.content ?? '',
      lastMessageId: cachedLastMessage?.id ?? row.lastMessageId,
      lastMessageType: cachedLastMessage?.type ?? 0,
      lastMessageHasAttachments: _hasAttachments(cachedLastMessage),
      lastMessagePollQuestion: _pollQuestion(cachedLastMessage),
      lastMessageAuthorId: cachedLastMessage?.authorId,
      lastMessageAuthorName: lastMessageAuthor == null
          ? null
          : resolveSystemBotDisplayName(
              userId: lastMessageAuthor.id,
              fallbackName:
                  lastMessageAuthor.globalName ?? lastMessageAuthor.username,
              productName: productName,
            ),
      lastMessageMentionedUserId: _firstMentionedUserId(cachedLastMessage),
      lastMessageMentionedUserName:
          lastMessageMentionedUser?.globalName ??
          lastMessageMentionedUser?.username,
      lastMessageTime: row.lastMessageTime,
      unreadCount: unreadCount ?? row.unreadCount,
      groupMembers: groupMembers,
      channelNicks: channelNicks,
      remoteRecipientIds: remoteRecipientIds,
    );
  }

  static String? mentionedUserIdFromMessage(db.Message message) {
    return _firstMentionedUserId(message);
  }

  static String? _pollQuestion(db.Message? message) {
    if (message == null) {
      return null;
    }
    if (message.type == messageTypePollResult) {
      return PollResult.fromEmbeds(Message.fromRow(message).embeds)?.question;
    }
    return MessagePoll.tryDecode(message.pollJson)?.question;
  }

  static bool _hasAttachments(db.Message? message) {
    if (message == null) {
      return false;
    }
    final String json = message.attachmentsJson;
    if (json.isEmpty || json == '[]') {
      return false;
    }
    try {
      final List<dynamic> list = jsonDecode(json) as List<dynamic>;
      return list.isNotEmpty;
    } on Object {
      return false;
    }
  }

  static String? _firstMentionedUserId(db.Message? message) {
    if (message == null) {
      return null;
    }
    final String json = message.mentionedUserIdsJson;
    if (json.isEmpty || json == '[]') {
      return null;
    }
    try {
      final List<dynamic> list = jsonDecode(json) as List<dynamic>;
      if (list.isEmpty) {
        return null;
      }
      final String id = list.first.toString();
      return id.isEmpty ? null : id;
    } on Object {
      return null;
    }
  }
}

String dmConversationDisplayName(FluxerLocalizations l10n, DmConversation dm) {
  if (dm.isPersonalNotes) {
    return l10n.personalNotesTitle;
  }
  if (dm.isGroup) {
    return dm.name ?? l10n.guildNavbarGroupDm;
  }
  return dm.recipientName;
}
