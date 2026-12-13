import 'dart:async';
import 'dart:convert';

import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/data/reaction_delta_utils.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_dart/gateway.dart';

class ReactionHandler {
  ReactionHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  Future<void> handleReactionAdd(MessageReactionAddEvent event) async {
    _ctx.members.hydrateEmbeddedMember(event.guildId, event.member);
    await _enqueueReactionChange(
      messageId: event.messageId,
      channelId: event.channelId,
      emoji: event.emoji,
      isAdd: true,
      userId: event.userId,
    );
    if (_gateway.reactionWriteBatcher == null) {
      _ctx.emit(
        () => _gateway.onMessageReactionChange?.call(
          event.channelId,
          event.messageId,
        ),
      );
    }
  }

  Future<void> handleReactionRemove(MessageReactionRemoveEvent event) async {
    _ctx.members.hydrateEmbeddedMember(event.guildId, event.member);
    await _enqueueReactionChange(
      messageId: event.messageId,
      channelId: event.channelId,
      emoji: event.emoji,
      isAdd: false,
      userId: event.userId,
    );
    if (_gateway.reactionWriteBatcher == null) {
      _ctx.emit(
        () => _gateway.onMessageReactionChange?.call(
          event.channelId,
          event.messageId,
        ),
      );
    }
  }

  Future<void> _enqueueReactionChange({
    required String messageId,
    required String channelId,
    required ReactionEmoji emoji,
    required bool isAdd,
    String? userId,
  }) async {
    final bool isCurrentUser =
        userId != null && _ctx.selfUserId != null && userId == _ctx.selfUserId;
    if (_gateway.reactionWriteBatcher != null) {
      _gateway.reactionWriteBatcher!.enqueue(
        messageId: messageId,
        channelId: channelId,
        emoji: emoji,
        isAdd: isAdd,
        isCurrentUser: isCurrentUser,
      );
      return;
    }
    await _gateway.messageWriteBatcher?.settle(channelId, <String>[messageId]);
    await _modifyReaction(
      channelId,
      messageId,
      emoji,
      isAdd: isAdd,
      userId: userId,
    );
  }

  Future<void> handleReactionRemoveAll(
    MessageReactionRemoveAllEvent event,
  ) async {
    await _gateway.messageWriteBatcher?.settle(event.channelId, <String>[
      event.messageId,
    ]);
    await _gateway.reactionWriteBatcher?.flush(
      event.channelId,
      event.messageId,
    );
    await _gateway.database.messageDao.updateReactions(
      event.channelId,
      event.messageId,
      '[]',
    );
    _ctx.emit(
      () => _gateway.onMessageReactionChange?.call(
        event.channelId,
        event.messageId,
      ),
    );
  }

  Future<void> handleReactionRemoveEmoji(
    MessageReactionRemoveEmojiEvent event,
  ) async {
    await _gateway.messageWriteBatcher?.settle(event.channelId, <String>[
      event.messageId,
    ]);
    await _gateway.reactionWriteBatcher?.flush(
      event.channelId,
      event.messageId,
    );
    await _removeEmojiReaction(
      event.channelId,
      event.messageId,
      event.emoji.name,
      event.emoji.id,
    );
    _ctx.emit(
      () => _gateway.onMessageReactionChange?.call(
        event.channelId,
        event.messageId,
      ),
    );
  }

  Future<void> _modifyReaction(
    String channelId,
    String messageId,
    ReactionEmoji emoji, {
    required bool isAdd,
    String? userId,
  }) async {
    final String? reactionsJson = await _gateway.database.messageDao
        .getReactionsJson(channelId, messageId);
    if (reactionsJson == null) {
      return;
    }

    final reactions = decodeMessageReactionsJson(reactionsJson);
    final isCurrentUser =
        userId != null && _ctx.selfUserId != null && userId == _ctx.selfUserId;

    if (!applyMessageReactionDelta(
      reactions,
      emoji,
      isAdd: isAdd,
      isCurrentUser: isCurrentUser,
    )) {
      return;
    }

    await _gateway.database.messageDao.updateReactions(
      channelId,
      messageId,
      jsonEncode(reactions),
    );
  }

  Future<void> _removeEmojiReaction(
    String channelId,
    String messageId,
    String emojiName,
    String? emojiId,
  ) async {
    final String? reactionsJson = await _gateway.database.messageDao
        .getReactionsJson(channelId, messageId);
    if (reactionsJson == null) {
      return;
    }

    final reactions = decodeMessageReactionsJson(reactionsJson)
      ..removeWhere(
        (r) =>
            (r['emoji'] as String?) == emojiName &&
            (r['emojiId'] as String?) == emojiId,
      );
    await _gateway.database.messageDao.updateReactions(
      channelId,
      messageId,
      jsonEncode(reactions),
    );
  }

  Future<void> handlePollVotes(
    String channelId,
    String messageId,
    List<GatewayPollVote> votes, {
    required bool isAdd,
  }) async {
    logGatewayDebug(
      () => talker.debug(
        '[Gateway] MESSAGE_POLL_VOTE_${isAdd ? 'ADD' : 'REMOVE'}: '
        '$messageId (${votes.length})',
      ),
    );
    final String? selfUserId = _ctx.selfUserId;
    final List<PollVoteDelta> deltas = <PollVoteDelta>[
      for (final GatewayPollVote vote in votes)
        if (vote.answerId case final int answerId)
          PollVoteDelta(
            answerId: answerId,
            isAdd: isAdd,
            isCurrentUser: selfUserId != null && vote.userId == selfUserId,
          ),
    ];
    final int answerless = votes.length - deltas.length;
    if (answerless > 0) {
      _ctx.emit(
        () => _gateway.onPollAnswerlessVotes?.call(
          channelId,
          messageId,
          change: isAdd ? answerless : -answerless,
        ),
      );
    }
    if (deltas.isEmpty) {
      return;
    }
    final MessagePoll? poll = await writePoll(
      channelId,
      messageId,
      (MessagePoll current) => current.applyVotes(deltas),
    );
    if (poll != null) {
      _ctx.emit(
        () => _gateway.onMessagePollChange?.call(channelId, messageId, poll),
      );
    }
  }

  Future<MessagePoll?> writePoll(
    String channelId,
    String messageId,
    MessagePoll Function(MessagePoll current) update,
  ) async {
    await _gateway.messageWriteBatcher?.settle(channelId, <String>[messageId]);
    return await _gateway.database.messageDao.updatePoll(
      channelId,
      messageId,
      update,
    );
  }

  Future<void> handleReactionAddMany(MessageReactionAddManyEvent event) async {
    await _gateway.reactionWriteBatcher?.flush(
      event.channelId,
      event.messageId,
    );
    final String? reactionsJson = await _gateway.database.messageDao
        .getReactionsJson(event.channelId, event.messageId);
    if (reactionsJson == null) {
      return;
    }
    final reactions = decodeMessageReactionsJson(reactionsJson);
    for (final r in event.reactions) {
      final emoji = r['emoji'] as Map<String, dynamic>?;
      if (emoji == null) {
        continue;
      }
      applyMessageReactionDelta(
        reactions,
        ReactionEmoji(
          name: emoji['name'] as String? ?? '',
          id: emoji['id'] as String?,
        ),
        isAdd: true,
        isCurrentUser: false,
      );
    }
    await _gateway.database.messageDao.updateReactions(
      event.channelId,
      event.messageId,
      jsonEncode(reactions),
    );
    _ctx.emit(
      () => _gateway.onMessageReactionChange?.call(
        event.channelId,
        event.messageId,
      ),
    );
  }
}
