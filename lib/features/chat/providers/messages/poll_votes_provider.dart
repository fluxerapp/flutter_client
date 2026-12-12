import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'poll_votes_provider.g.dart';

@Riverpod(keepAlive: true)
PollVotes pollVotes(Ref ref) => PollVotes(ref);

class PollVotes {
  PollVotes(this._ref);

  static const int _kMaxRateLimitRetries = 3;

  final Ref _ref;
  final Map<String, _PendingPollVotes> _pending = <String, _PendingPollVotes>{};

  Future<void> setVotes({
    required String channelId,
    required String messageId,
    required MessagePoll poll,
    required List<int> answerIds,
  }) async {
    final List<int> requested = answerIds.toSet().toList(growable: false);
    final List<int> current = poll.votedAnswerIds;
    if (current.length == requested.length &&
        requested.every(current.contains)) {
      return;
    }
    final _PendingPollVotes pending = _pending.putIfAbsent(
      messageId,
      () => _PendingPollVotes(confirmed: current),
    );
    final int serial = ++pending.serial;
    pending
      ..inFlight += 1
      ..poll = poll;
    final Future<void> applied = _apply(
      channelId,
      messageId,
      pending,
      (MessagePoll value) => value.withCurrentUserVotes(requested),
    );
    final String? account = accountUserIdOrNull(_ref);
    final Future<void> request = pending.queue.then(
      (_) => _submit(channelId, messageId, requested, account: account),
    );
    pending.queue = request.then<void>((_) {}, onError: (Object _) {});
    try {
      await request;
      pending.confirmed = requested;
      await applied;
      if (_ref.mounted && pending.serial == serial) {
        await _apply(
          channelId,
          messageId,
          pending,
          (MessagePoll value) => value.withCurrentUserVotes(requested),
        );
      }
    } on Object catch (error) {
      talker.warning('[PollVotes] vote on $messageId failed', error);
      await applied;
      if (!_ref.mounted) {
        return;
      }
      if (pending.serial == serial) {
        final List<int> confirmed = pending.confirmed;
        await _apply(
          channelId,
          messageId,
          pending,
          (MessagePoll value) => value.withCurrentUserVotes(confirmed),
        );
      }
      unawaited(showApiErrorFromRoot(ApiErrorAction.votePoll, error));
    } finally {
      await _settle(channelId, messageId, pending);
    }
  }

  Future<void> handleOwnVotes({
    required String channelId,
    required String messageId,
    required List<int> answerIds,
  }) async {
    final _PendingPollVotes? pending = _pending[messageId];
    if (pending != null) {
      pending.deferred = answerIds;
      return;
    }
    await _write(
      channelId,
      messageId,
      (MessagePoll value) => value.withOwnVotes(answerIds),
    );
  }

  Future<void> endPoll({
    required String channelId,
    required String messageId,
  }) async {
    try {
      final Message ended = await _ref
          .read(messageRepositoryProvider)
          .endPoll(channelId: channelId, messageId: messageId);
      final MessagePoll? poll = ended.poll;
      if (poll != null && _ref.mounted) {
        await _write(
          channelId,
          messageId,
          (MessagePoll value) => value.mergeUpdate(poll),
        );
      }
    } on Object catch (error) {
      talker.warning('[PollVotes] ending $messageId failed', error);
      unawaited(showApiErrorFromRoot(ApiErrorAction.endPoll, error));
    }
  }

  Future<void> _submit(
    String channelId,
    String messageId,
    List<int> answerIds, {
    required String? account,
  }) async {
    for (int attempt = 0; _isAccount(account); attempt++) {
      try {
        await _ref
            .read(messageRepositoryProvider)
            .setPollVotes(
              channelId: channelId,
              messageId: messageId,
              answerIds: answerIds,
            );
        return;
      } on DioException catch (error) {
        if (error.response?.statusCode != 429 ||
            attempt >= _kMaxRateLimitRetries) {
          rethrow;
        }
        final int backoffMs = 1000 << attempt;
        final int retryAfterMs = retryAfterMsFromDioException(error) ?? 0;
        await Future<void>.delayed(
          Duration(
            milliseconds: retryAfterMs > backoffMs ? retryAfterMs : backoffMs,
          ),
        );
      }
    }
  }

  bool _isAccount(String? account) =>
      _ref.mounted && accountUserIdOrNull(_ref) == account;

  Future<void> _apply(
    String channelId,
    String messageId,
    _PendingPollVotes pending,
    MessagePoll Function(MessagePoll value) update,
  ) async {
    final MessagePoll optimistic = update(pending.poll);
    if (optimistic != pending.poll) {
      pending.poll = optimistic;
      _emit(channelId, messageId, optimistic);
    }
    pending.poll = await _write(channelId, messageId, update) ?? pending.poll;
  }

  Future<MessagePoll?> _write(
    String channelId,
    String messageId,
    MessagePoll Function(MessagePoll value) update,
  ) async {
    final MessagePoll? poll;
    try {
      await _ref.read(messageWriteBatcherProvider).settle(channelId, <String>[
        messageId,
      ]);
      if (!_ref.mounted) {
        return null;
      }
      poll = await _ref
          .read(fluxerDatabaseProvider)
          .messageDao
          .updatePoll(channelId, messageId, update);
    } on Object catch (error) {
      talker.warning('[PollVotes] storing $messageId failed', error);
      return null;
    }
    if (poll != null && _ref.mounted) {
      _emit(channelId, messageId, poll);
    }
    return poll;
  }

  Future<void> _settle(
    String channelId,
    String messageId,
    _PendingPollVotes pending,
  ) async {
    pending.inFlight -= 1;
    if (pending.inFlight > 0) {
      return;
    }
    _pending.remove(messageId);
    final List<int>? deferred = pending.deferred;
    if (deferred != null && _ref.mounted) {
      await handleOwnVotes(
        channelId: channelId,
        messageId: messageId,
        answerIds: deferred,
      );
    }
  }

  void _emit(String channelId, String messageId, MessagePoll poll) => _ref
      .read(messageRealtimeBusProvider)
      .emit(
        MessagePollChanged(
          channelId: channelId,
          messageId: messageId,
          poll: poll,
        ),
      );
}

class _PendingPollVotes {
  _PendingPollVotes({required this.confirmed});

  List<int> confirmed;
  List<int>? deferred;
  Future<void> queue = Future<void>.value();
  late MessagePoll poll;
  int serial = 0;
  int inFlight = 0;
}
