import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/providers/messages/live_poll_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'poll_voters_provider.g.dart';

class PollVotersState {
  const PollVotersState({
    required this.users,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  final List<UserPartialResponse> users;
  final bool hasMore;
  final bool isLoadingMore;
}

@riverpod
class PollVoters extends _$PollVoters {
  static const int _kFirstPageSize = 25;
  static const int _kPageSize = 100;
  static const Duration _kRefreshDelay = Duration(milliseconds: 300);

  Timer? _refreshTimer;
  int _generation = 0;

  @override
  Future<PollVotersState> build({
    required String channelId,
    required String messageId,
    required int answerId,
  }) {
    ref
      ..onDispose(() => _refreshTimer?.cancel())
      ..listen(
        livePollProvider(
          channelId,
          messageId,
        ).select((MessagePoll? poll) => poll?.countFor(answerId)),
        (_, _) {
          _refreshTimer?.cancel();
          _refreshTimer = Timer(_kRefreshDelay, () => unawaited(_refresh()));
        },
      );
    return _fetch(limit: _kFirstPageSize);
  }

  Future<void> loadMore() async {
    final PollVotersState? current = state.asData?.value;
    if (current == null ||
        current.isLoadingMore ||
        !current.hasMore ||
        current.users.isEmpty) {
      return;
    }
    final int generation = ++_generation;
    state = AsyncData<PollVotersState>(
      PollVotersState(users: current.users, hasMore: true, isLoadingMore: true),
    );
    try {
      final PollVotersState page = await _fetch(
        limit: _kPageSize,
        after: current.users.last.id,
      );
      if (!ref.mounted || generation != _generation) {
        return;
      }
      state = AsyncData<PollVotersState>(
        PollVotersState(
          users: <UserPartialResponse>[...current.users, ...page.users],
          hasMore: page.hasMore,
        ),
      );
    } on Exception {
      if (ref.mounted && generation == _generation) {
        state = AsyncData<PollVotersState>(current);
      }
    }
  }

  Future<void> _refresh() async {
    final PollVotersState? current = state.asData?.value;
    if (!ref.mounted || current == null) {
      return;
    }
    final int generation = ++_generation;
    try {
      final PollVotersState page = await _fetch(
        limit: math.min(
          _kPageSize,
          math.max(_kFirstPageSize, current.users.length + 1),
        ),
      );
      if (!ref.mounted || generation != _generation) {
        return;
      }
      state = AsyncData<PollVotersState>(page);
    } on Exception {
      if (ref.mounted && generation == _generation) {
        state = AsyncData<PollVotersState>(
          PollVotersState(users: current.users, hasMore: current.hasMore),
        );
      }
    }
  }

  Future<PollVotersState> _fetch({required int limit, String? after}) async {
    final PollAnswerVotersResponse response = await ref
        .read(fluxerClientProvider)
        .channels
        .listPollAnswerVoters(
          channelId: channelId,
          messageId: messageId,
          answerId: answerId,
          limit: limit,
          after: after,
        );
    return PollVotersState(
      users: response.users,
      hasMore: response.users.length == limit,
    );
  }
}
