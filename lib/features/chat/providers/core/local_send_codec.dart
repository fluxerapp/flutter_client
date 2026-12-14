import 'dart:convert';

import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_dart/export.dart';

class RetrySendOptions {
  const RetrySendOptions({
    required this.replyMention,
    this.favoriteMemeId,
    this.favoriteItemId,
    this.tts = false,
    this.forward,
    this.poll,
  });

  final bool replyMention;
  final String? favoriteMemeId;
  final String? favoriteItemId;
  final bool tts;
  final ForwardSource? forward;
  final PollCreateRequest? poll;
}

class ForwardSource {
  const ForwardSource({
    required this.channelId,
    required this.messageId,
    this.guildId,
    this.attachmentIds,
    this.embedIndices,
  });

  final String channelId;
  final String messageId;
  final String? guildId;
  final List<String>? attachmentIds;
  final List<int>? embedIndices;
}

typedef StoredLocalSend = ({
  Message message,
  RetrySendOptions? options,
  bool maybeCreated,
});

String encodeLocalSend(
  Message local,
  RetrySendOptions? options, {
  required bool maybeCreated,
}) {
  final ForwardSource? forward = options?.forward;
  return jsonEncode(<String, Object?>{
    'author_name': local.authorName,
    'author_avatar': local.authorAvatar,
    'author_avatar_color': local.authorAvatarColor,
    'author_bot': local.authorIsBot,
    'author_system': local.authorIsSystem,
    'content': local.content,
    'timestamp': local.timestamp.millisecondsSinceEpoch,
    'reply_to_id': local.replyToId,
    'mentions': local.mentionedUserIds,
    'stickers': <Map<String, dynamic>>[
      for (final MessageSticker sticker in local.stickers) sticker.toJson(),
    ],
    'flags': local.flags,
    'message_reference': local.messageReference?.toJson(),
    'message_snapshots': <Map<String, dynamic>>[
      for (final MessageSnapshot snapshot in local.messageSnapshots)
        snapshot.toJson(),
    ],
    'maybe_created': maybeCreated,
    if (options != null) ...<String, Object?>{
      'reply_mention': options.replyMention,
      'favorite_meme_id': options.favoriteMemeId,
      'favorite_item_id': options.favoriteItemId,
      'tts': options.tts,
      'poll_request': options.poll?.toJson(),
    },
    if (forward != null)
      'forward': <String, Object?>{
        'channel_id': forward.channelId,
        'message_id': forward.messageId,
        'guild_id': forward.guildId,
        'attachment_ids': forward.attachmentIds,
        'embed_indices': forward.embedIndices,
      },
  });
}

StoredLocalSend? decodeLocalSend(
  db.LocalMessageSend row, {
  required String sendError,
}) {
  try {
    final Map<String, dynamic> json =
        jsonDecode(row.payloadJson) as Map<String, dynamic>;
    final Map<String, dynamic>? reference =
        json['message_reference'] as Map<String, dynamic>?;
    final Map<String, dynamic>? forward =
        json['forward'] as Map<String, dynamic>?;
    final Message message = Message(
      id: row.clientNonce,
      channelId: row.channelId,
      authorId: row.authorId,
      authorName: json['author_name'] as String? ?? '',
      authorAvatar: json['author_avatar'] as String?,
      authorAvatarColor: json['author_avatar_color'] as int?,
      authorIsBot: json['author_bot'] as bool? ?? false,
      authorIsSystem: json['author_system'] as bool? ?? false,
      content: json['content'] as String? ?? '',
      timestamp: DateTime.fromMillisecondsSinceEpoch(json['timestamp'] as int),
      replyToId: json['reply_to_id'] as String?,
      mentionedUserIds: <String>[
        for (final Object? id in json['mentions'] as List<dynamic>? ?? const [])
          id! as String,
      ],
      stickers: <MessageSticker>[
        for (final Object? sticker
            in json['stickers'] as List<dynamic>? ?? const [])
          MessageSticker.fromJson(sticker! as Map<String, dynamic>),
      ],
      flags: json['flags'] as int? ?? 0,
      messageReference: reference == null
          ? null
          : MessageReference.fromJson(reference),
      messageSnapshots: <MessageSnapshot>[
        for (final Object? snapshot
            in json['message_snapshots'] as List<dynamic>? ?? const [])
          MessageSnapshot.fromJson(snapshot! as Map<String, dynamic>),
      ],
      deliveryState: MessageDeliveryState.failed,
      sendError: sendError,
      clientNonce: row.clientNonce,
    );
    final Map<String, dynamic>? pollJson =
        json['poll_request'] as Map<String, dynamic>?;
    final PollCreateRequest? poll = pollJson == null
        ? null
        : PollCreateRequest.fromJson(pollJson);
    final RetrySendOptions? options =
        json.containsKey('reply_mention') || forward != null
        ? RetrySendOptions(
            replyMention: json['reply_mention'] as bool? ?? true,
            favoriteMemeId: json['favorite_meme_id'] as String?,
            favoriteItemId: json['favorite_item_id'] as String?,
            tts: json['tts'] as bool? ?? false,
            poll: poll,
            forward: forward == null
                ? null
                : ForwardSource(
                    channelId: forward['channel_id'] as String,
                    messageId: forward['message_id'] as String,
                    guildId: forward['guild_id'] as String?,
                    attachmentIds: (forward['attachment_ids'] as List<dynamic>?)
                        ?.cast<String>(),
                    embedIndices: (forward['embed_indices'] as List<dynamic>?)
                        ?.cast<int>(),
                  ),
          )
        : null;
    return (
      message: poll == null
          ? message
          : message.copyWith(
              poll: MessagePoll.fromRequest(poll, createdAt: message.timestamp),
            ),
      options: options,
      maybeCreated: json['maybe_created'] as bool? ?? true,
    );
  } on Object catch (error) {
    talker.warning('[ChatViewModel] unreadable local send: $error');
    return null;
  }
}
