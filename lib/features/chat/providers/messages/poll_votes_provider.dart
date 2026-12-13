import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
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
import 'package:fluxer_dart/export.dart' show PollResultsVisibility;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'poll_votes_provider.g.dart';

@Riverpod(keepAlive: true)
PollVotes pollVotes(Ref ref) => PollVotes(ref);

class PollVotes {
  PollVotes(this._ref);

  static const int _kMaxRateLimitRetries = 3;

  final Ref _ref;
  final Map<String, _PendingPollVotes> _pending = <String, _PendingPollVotes>{};
  final Map<String, ({int added, int removed})> _expectedEchoes =
      <String, ({int added, int removed})>{};
  final Map<String, Future<void>> _refreshes = <String, Future<void>>{};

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
    final bool echoes = poll.ownVoteEcho == PollVoteEcho.answerlessShown;
    final int added = requested.where((int id) => !current.contains(id)).length;
    final int removed = current
        .where((int id) => !requested.contains(id))
        .length;
    if (echoes) {
      _expectEchoes(messageId, added: added, removed: removed);
    }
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
    bool refresh = false;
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
      refresh = poll.resultsVisibility == PollResultsVisibility.afterVoting;
    } on Object catch (error) {
      talker.warning('[PollVotes] vote on $messageId failed', error);
      if (echoes) {
        _expectEchoes(messageId, added: -added, removed: -removed);
      }
      await applied;
      if (!_ref.mounted) {
        return;
      }
      final bool expired =
          error is DioException &&
          apiErrorCodeFromDioException(error) == 'POLL_EXPIRED';
      if (pending.serial == serial) {
        final List<int> confirmed = pending.confirmed;
        final DateTime now = clock.now();
        await _apply(channelId, messageId, pending, (MessagePoll value) {
          final MessagePoll restored = value.withCurrentUserVotes(confirmed);
          return expired ? restored.endedBy(now) : restored;
        });
      }
      refresh = expired;
      unawaited(showApiErrorFromRoot(ApiErrorAction.votePoll, error));
    } finally {
      await _settle(channelId, messageId, pending);
    }
    if (refresh && _ref.mounted) {
      refreshResults(channelId: channelId, messageId: messageId);
    }
  }

  Future<void> handleAnswerlessVotes({
    required String channelId,
    required String messageId,
    required int change,
  }) async {
    final ({int added, int removed}) expected =
        _expectedEchoes[messageId] ?? (added: 0, removed: 0);
    final int echoed = change > 0
        ? math.min(change, expected.added)
        : math.min(-change, expected.removed);
    if (echoed > 0) {
      _expectEchoes(
        messageId,
        added: change > 0 ? -echoed : 0,
        removed: change > 0 ? 0 : -echoed,
      );
    }
    final int remaining = change > 0 ? change - echoed : change + echoed;
    if (remaining == 0) {
      return;
    }
    await _write(
      channelId,
      messageId,
      (MessagePoll value) => value.withAnswerlessVotes(
        added: math.max(0, remaining),
        removed: math.max(0, -remaining),
      ),
    );
  }

  void refreshResults({required String channelId, required String messageId}) {
    if (_refreshes.containsKey(messageId) || _pending.containsKey(messageId)) {
      return;
    }
    final Future<void> refresh = _fetchResults(channelId, messageId)
        .catchError((Object error) {
          talker.warning('[PollVotes] refreshing $messageId failed', error);
        })
        .whenComplete(() => _refreshes.remove(messageId));
    _refreshes[messageId] = refresh;
  }

  Future<void> _fetchResults(String channelId, String messageId) async {
    final Message message = await _ref
        .read(messageRepositoryProvider)
        .fetchMessage(channelId: channelId, messageId: messageId);
    final MessagePoll? poll = message.poll;
    if (poll == null || !_ref.mounted || _pending.containsKey(messageId)) {
      return;
    }
    await _write(
      channelId,
      messageId,
      (MessagePoll value) => value.mergeUpdate(poll),
    );
  }

  void _expectEchoes(
    String messageId, {
    required int added,
    required int removed,
  }) {
    final ({int added, int removed}) current =
        _expectedEchoes[messageId] ?? (added: 0, removed: 0);
    final ({int added, int removed}) next = (
      added: math.max(0, current.added + added),
      removed: math.max(0, current.removed + removed),
    );
    if (next.added == 0 && next.removed == 0) {
      _expectedEchoes.remove(messageId);
    } else {
      _expectedEchoes[messageId] = next;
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
