import 'dart:async';

import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/data/channel_pins_repository.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'details_providers.g.dart';

@Riverpod(keepAlive: true)
ChannelPinsRepository channelPinsRepository(Ref ref) => ChannelPinsRepository(
  ref.watch(fluxerClientProvider),
  ref.watch(fluxerDatabaseProvider),
  ref.watch(currentUserIdProvider),
  workerApi: ref.watch(fluxerWorkerApiProvider),
);

class ChannelPinsState {
  const ChannelPinsState({
    required this.items,
    required this.hasMore,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  final List<PinnedMessageEntry> items;
  final bool hasMore;
  final bool isLoadingMore;
  final String? errorMessage;

  ChannelPinsState copyWith({
    List<PinnedMessageEntry>? items,
    bool? hasMore,
    bool? isLoadingMore,
    Object? errorMessage = _unset,
  }) {
    return ChannelPinsState(
      items: items ?? this.items,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage == _unset
          ? this.errorMessage
          : errorMessage as String?,
    );
  }
}

@riverpod
class ChannelPins extends _$ChannelPins {
  StreamSubscription<MessageRealtimeEvent>? _realtimeSub;

  @override
  Future<ChannelPinsState> build(String channelId) async {
    if (await ref.watch(
      shouldShowMatureContentGateProvider(channelId).future,
    )) {
      return const ChannelPinsState(
        items: <PinnedMessageEntry>[],
        hasMore: false,
      );
    }
    final bus = ref.watch(messageRealtimeBusProvider);
    unawaited(_realtimeSub?.cancel());
    _realtimeSub = bus.stream.listen(_onRealtimeEvent);
    ref.onDispose(() => unawaited(_realtimeSub?.cancel()));
    final page = await ref
        .read(channelPinsRepositoryProvider)
        .listPinnedMessages(channelId: channelId);
    return ChannelPinsState(items: page.items, hasMore: page.hasMore);
  }

  void _onRealtimeEvent(MessageRealtimeEvent event) {
    final current = state.asData?.value;
    if (current == null) {
      return;
    }
    switch (event) {
      case MessageUpdated(:final event, :final mentionsCurrentUser):
        if (event.message.channelId != channelId) {
          return;
        }
        final String messageId = event.message.id;
        final int idx = current.items.indexWhere(
          (entry) => entry.message.id == messageId,
        );
        if (idx == -1) {
          return;
        }
        final Message merged = current.items[idx].message.applyGatewayUpdate(
          event.message,
          isMentioned: mentionsCurrentUser,
        );
        final List<PinnedMessageEntry> items = List<PinnedMessageEntry>.from(
          current.items,
        );
        items[idx] = PinnedMessageEntry(
          message: merged,
          pinnedAt: current.items[idx].pinnedAt,
        );
        state = AsyncData(current.copyWith(items: items));
      case MessageDeleted(:final event):
        if (event.channelId != channelId) {
          return;
        }
        _removePinnedMessages(current, {event.messageId});
      case MessagesDeletedBulk(:final event):
        if (event.channelId != channelId) {
          return;
        }
        _removePinnedMessages(current, event.ids.toSet());
      case MessagePollChanged():
        final int index = current.items.indexWhere(
          (PinnedMessageEntry entry) => entry.message.id == event.messageId,
        );
        if (event.channelId != channelId || index == -1) {
          return;
        }
        state = AsyncData(
          current.copyWith(
            items: List<PinnedMessageEntry>.of(current.items)
              ..[index] = PinnedMessageEntry(
                message: current.items[index].message.copyWith(
                  poll: event.poll,
                ),
                pinnedAt: current.items[index].pinnedAt,
              ),
          ),
        );
      case MessageCreated():
      case MessageReactionsChanged():
        return;
    }
  }

  void _removePinnedMessages(ChannelPinsState current, Set<String> messageIds) {
    if (messageIds.isEmpty) {
      return;
    }
    final List<PinnedMessageEntry> items = current.items
        .where((entry) => !messageIds.contains(entry.message.id))
        .toList();
    if (items.length == current.items.length) {
      return;
    }
    state = AsyncData(current.copyWith(items: items));
  }

  Future<void> loadMore() async {
    final current = state.asData?.value;
    if (current == null ||
        current.isLoadingMore ||
        !current.hasMore ||
        current.items.isEmpty) {
      return;
    }

    state = AsyncData(current.copyWith(isLoadingMore: true));
    try {
      final page = await ref
          .read(channelPinsRepositoryProvider)
          .listPinnedMessages(
            channelId: channelId,
            before: current.items.last.pinnedAt,
          );
      if (!ref.mounted) {
        return;
      }
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...page.items],
          hasMore: page.hasMore,
          isLoadingMore: false,
          errorMessage: null,
        ),
      );
    } on Exception {
      if (!ref.mounted) {
        return;
      }
      state = AsyncData(
        current.copyWith(
          isLoadingMore: false,
          errorMessage: 'Failed to load pinned messages',
        ),
      );
    }
  }

  Future<void> unpin(PinnedMessageEntry entry) async {
    final current = state.asData?.value;
    if (current == null) {
      return;
    }

    await ref
        .read(channelPinsRepositoryProvider)
        .unpinMessage(channelId: channelId, messageId: entry.message.id);
    if (!ref.mounted) {
      return;
    }

    state = AsyncData(
      current.copyWith(
        items: [
          for (final item in current.items)
            if (item.message.id != entry.message.id) item,
        ],
      ),
    );
  }
}

const Object _unset = Object();
