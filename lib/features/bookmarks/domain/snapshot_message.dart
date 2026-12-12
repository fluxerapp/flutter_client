import 'dart:convert';

import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const int _kDefaultMessageType = 0;

List<Map<String, Object?>> _maps(Object? value) => <Map<String, Object?>>[
  if (value is List)
    for (final Object? entry in value)
      if (entry is Map) entry.cast<String, Object?>(),
];

List<Map<String, Object?>> _snapshotAttachments(Object? value) =>
    <Map<String, Object?>>[
      for (final Map<String, Object?> attachment in _maps(value))
        if (attachment['url'] == null)
          <String, Object?>{
            ...attachment,
            'proxy_url': null,
            'width': null,
            'height': null,
            'expires_at': null,
          }
        else if (attachment['expired'] == true)
          attachment
        else
          <String, Object?>{...attachment, 'expires_at': null},
    ];

sdk.SavedMessageItemResponseMessage? _snapshotWire(BookmarkItem item) {
  final sdk.SavedMessageItemResponseMessage? source = item.message;
  if (source == null) {
    return null;
  }
  final Map<String, Object?> message =
      jsonDecode(jsonEncode(source.toJson())) as Map<String, Object?>;
  return sdk.SavedMessageItemResponseMessage.fromJson(<String, Object?>{
    ...message,
    'attachments': _snapshotAttachments(message['attachments']),
    'message_snapshots': <Map<String, Object?>>[
      for (final Map<String, Object?> forward in _maps(
        message['message_snapshots'],
      ))
        <String, Object?>{
          ...forward,
          'attachments': _snapshotAttachments(forward['attachments']),
        },
    ],
  });
}

Message? bookmarkSnapshotMessage(BookmarkItem item) {
  if (item.message == null || (item.contentHidden ?? false)) {
    return null;
  }
  final sdk.SavedMessageItemResponseMessage? wire = _snapshotWire(item);
  if (wire == null) {
    return null;
  }
  final List<MessageSnapshot> forwards =
      wire.messageSnapshots?.map(MessageSnapshot.fromSdk).toList() ??
      const <MessageSnapshot>[];
  final sdk.SavedMessageItemResponseMessageMessageReference? reference =
      wire.messageReference;
  final bool brokenReply = reference != null && forwards.isEmpty;
  return Message(
    id: wire.id,
    channelId: wire.channelId,
    authorId: wire.author.id,
    authorName: resolveMessageAuthorName(wire.author),
    authorAvatar: wire.author.avatar,
    authorAvatarColor: wire.author.avatarColor,
    authorIsBot: wire.author.bot ?? false,
    authorIsSystem: wire.author.system ?? false,
    authorPublicFlags: wire.author.flags,
    webhookId: wire.webhookId,
    content: wire.content,
    timestamp: wire.timestamp,
    editedTimestamp: wire.editedTimestamp,
    embeds: wire.embeds?.map(Embed.fromSdk).toList() ?? const <Embed>[],
    attachments:
        wire.attachments?.map(Attachment.fromSdk).toList() ??
        const <Attachment>[],
    stickers:
        wire.stickers?.map(MessageSticker.fromSdk).toList() ??
        const <MessageSticker>[],
    replyToId: brokenReply ? null : reference?.messageId,
    messageReference: reference == null || brokenReply
        ? null
        : MessageReference(
            channelId: reference.channelId,
            messageId: reference.messageId ?? '',
            guildId: reference.guildId,
            type: reference.type,
          ),
    messageSnapshots: forwards,
    isPinned: wire.pinned,
    mentionEveryone: wire.mentionEveryone,
    mentionedUserIds: <String>[
      for (final sdk.UserPartialResponse user in wire.mentions) user.id,
    ],
    mentionRoles: List<String>.from(wire.mentionRoles),
    supplementalUserIds: supplementalUserIdsFromSdk(wire.users),
    mentionChannels: parseMessageChannelMentions(wire.mentionChannels),
    type: brokenReply
        ? _kDefaultMessageType
        : (wire.type.json ?? _kDefaultMessageType),
    flags: wire.flags,
    call: wire.call == null
        ? null
        : MessageCall.fromSdk(
            participants: wire.call!.participants,
            endedTimestamp: wire.call!.endedTimestamp,
          ),
    tts: wire.tts,
  );
}
