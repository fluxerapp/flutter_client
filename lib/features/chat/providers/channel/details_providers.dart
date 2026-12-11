import 'dart:async';
import 'dart:math' as math;

import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/data/channel_pins_repository.dart';
import 'package:fluxer_app/features/chat/data/channel_search_query_parser.dart';
import 'package:fluxer_app/features/chat/data/message_search_mature_content.dart';
import 'package:fluxer_app/features/chat/data/message_search_repository.dart';
import 'package:fluxer_app/features/chat/domain/channel_search_chip_filters.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'details_providers.g.dart';

@Riverpod(keepAlive: true)
ChannelPinsRepository channelPinsRepository(Ref ref) => ChannelPinsRepository(
  ref.watch(fluxerClientProvider),
  ref.watch(fluxerDatabaseProvider),
  ref.watch(currentUserIdProvider),
  workerApi: ref.watch(fluxerWorkerApiProvider),
);

@Riverpod(keepAlive: true)
MessageSearchRepository messageSearchRepository(Ref ref) =>
    MessageSearchRepository(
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
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...page.items],
          hasMore: page.hasMore,
          isLoadingMore: false,
          errorMessage: null,
        ),
      );
    } on Exception {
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

class ChannelSearchState {
  const ChannelSearchState({
    required this.query,
    this.results = const <MessageSearchResultEntry>[],
    this.total = 0,
    this.hasMore = false,
    this.isSearching = false,
    this.isLoadingMore = false,
    this.indexing = false,
    this.hasSearched = false,
    this.errorMessage,
  });

  final MessageSearchQuery query;
  final List<MessageSearchResultEntry> results;
  final int total;
  final bool hasMore;
  final bool isSearching;
  final bool isLoadingMore;
  final bool indexing;
  final bool hasSearched;
  final String? errorMessage;

  ChannelSearchState copyWith({
    MessageSearchQuery? query,
    List<MessageSearchResultEntry>? results,
    int? total,
    bool? hasMore,
    bool? isSearching,
    bool? isLoadingMore,
    bool? indexing,
    bool? hasSearched,
    Object? errorMessage = _unset,
  }) {
    return ChannelSearchState(
      query: query ?? this.query,
      results: results ?? this.results,
      total: total ?? this.total,
      hasMore: hasMore ?? this.hasMore,
      isSearching: isSearching ?? this.isSearching,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      indexing: indexing ?? this.indexing,
      hasSearched: hasSearched ?? this.hasSearched,
      errorMessage: errorMessage == _unset
          ? this.errorMessage
          : errorMessage as String?,
    );
  }
}

@riverpod
class ChannelSearch extends _$ChannelSearch {
  Timer? _indexingPoll;
  int _indexingPollCount = 0;
  int _generation = 0;

  @override
  ChannelSearchState build(String channelId, String? guildId) {
    ref.onDispose(_stopIndexingPoll);
    return ChannelSearchState(
      query: MessageSearchQuery(channelId: channelId, guildId: guildId),
    );
  }

  Future<void> search({
    MessageSearchQuery? query,
    String? rawQuery,
    String? text,
    ChannelSearchParseHints? hints,
    ChannelSearchParseContext? context,
    MessageSearchScopeFilter? scope,
    MessageSearchSortFilter? sort,
    String? authorId,
    Set<MessageSearchContentFilter>? contentTypes,
    ChannelSearchChipFilters chipFilters = const ChannelSearchChipFilters(),
  }) async {
    final MessageSearchQuery nextQuery =
        query ??
        MessageSearchQuery.build(
          channelId: channelId,
          guildId: guildId,
          rawQuery: rawQuery ?? text ?? state.query.rawQuery,
          uiScope: scope ?? state.query.uiScope,
          uiSort: sort ?? state.query.uiSort,
          hints: hints ?? const ChannelSearchParseHints(),
          context: context ?? const ChannelSearchParseContext(),
          chipAuthorId: authorId,
          chipContentTypes: contentTypes,
          chipFilters: chipFilters,
        );
    final int generation = ++_generation;
    _stopIndexingPoll();
    if (!nextQuery.hasSearchTerms) {
      state = ChannelSearchState(query: nextQuery);
      return;
    }

    state = state.copyWith(
      query: nextQuery,
      isSearching: true,
      isLoadingMore: false,
      hasSearched: true,
      indexing: false,
      errorMessage: null,
    );
    try {
      final ({MessageSearchQuery query, MessageSearchPage page})? result =
          await _executeSearch(nextQuery);
      if (!ref.mounted || result == null || generation != _generation) {
        return;
      }
      _setSearchPage(result.query, result.page);
    } on Exception {
      if (!ref.mounted || generation != _generation) {
        return;
      }
      state = state.copyWith(isSearching: false, errorMessage: 'Search failed');
    }
  }

  Future<void> goToPage(int page) async {
    final MessageSearchQuery currentQuery = state.query;
    if (!currentQuery.hasSearchTerms || page < 1 || page == currentQuery.page) {
      return;
    }
    final int generation = ++_generation;
    _stopIndexingPoll();
    final MessageSearchQuery nextQuery = currentQuery.copyWith(page: page);
    state = state.copyWith(
      query: nextQuery,
      isSearching: true,
      isLoadingMore: false,
      errorMessage: null,
    );
    try {
      final ({MessageSearchQuery query, MessageSearchPage page})? result =
          await _executeSearch(nextQuery);
      if (!ref.mounted || result == null || generation != _generation) {
        return;
      }
      _setSearchPage(result.query, result.page);
    } on Exception {
      if (!ref.mounted || generation != _generation) {
        return;
      }
      state = state.copyWith(isSearching: false, errorMessage: 'Search failed');
    }
  }

  Future<void> loadMore() async {
    if (state.isSearching ||
        state.isLoadingMore ||
        !state.hasMore ||
        state.results.isEmpty) {
      return;
    }
    final MessageSearchQuery currentQuery = state.query;
    final MessageSearchQuery nextQuery = currentQuery.copyWith(
      page: currentQuery.page + 1,
    );
    final int generation = _generation;
    state = state.copyWith(isLoadingMore: true);
    try {
      final ({MessageSearchQuery query, MessageSearchPage page})? result =
          await _executeSearch(nextQuery);
      if (!ref.mounted || result == null || generation != _generation) {
        return;
      }
      _setSearchPage(
        result.query,
        result.page,
        results: [...state.results, ...result.page.results],
      );
    } on Exception {
      if (!ref.mounted || generation != _generation) {
        return;
      }
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: 'Failed to load more results',
      );
    }
  }

  void _setSearchPage(
    MessageSearchQuery query,
    MessageSearchPage page, {
    List<MessageSearchResultEntry>? results,
  }) {
    state = state.copyWith(
      query: query,
      results: results ?? page.results,
      total: page.total,
      hasMore: page.hasMore,
      isSearching: false,
      isLoadingMore: false,
      indexing: page.indexing,
      errorMessage: null,
    );
    if (page.indexing) {
      _scheduleIndexingPoll(query);
    } else {
      _stopIndexingPoll();
    }
  }

  void _scheduleIndexingPoll(MessageSearchQuery query) {
    _indexingPoll?.cancel();
    _indexingPoll = Timer(
      channelSearchIndexingPollInterval(_indexingPollCount),
      () => unawaited(_pollIndexing(query)),
    );
    _indexingPollCount++;
  }

  void _stopIndexingPoll() {
    _indexingPoll?.cancel();
    _indexingPoll = null;
    _indexingPollCount = 0;
  }

  Future<void> _pollIndexing(MessageSearchQuery query) async {
    _indexingPoll = null;
    if (!ref.mounted || !identical(state.query, query)) {
      return;
    }
    try {
      final ({MessageSearchQuery query, MessageSearchPage page})? result =
          await _executeSearch(query);
      if (!ref.mounted || result == null || !identical(state.query, query)) {
        return;
      }
      _setSearchPage(result.query, result.page);
    } on Exception {
      if (!ref.mounted || !identical(state.query, query)) {
        return;
      }
      _stopIndexingPoll();
      state = state.copyWith(indexing: false, errorMessage: 'Search failed');
    }
  }

  Future<({MessageSearchQuery query, MessageSearchPage page})?> _executeSearch(
    MessageSearchQuery query,
  ) async {
    final bool shouldShowGate = await ref.read(
      shouldShowMatureContentGateProvider(channelId).future,
    );
    if (!ref.mounted) {
      return null;
    }
    if (shouldShowGate) {
      return (
        query: query,
        page: MessageSearchPage(
          results: const <MessageSearchResultEntry>[],
          total: 0,
          page: query.page,
          hitsPerPage: kMessageSearchPageSize,
          indexing: false,
        ),
      );
    }

    final bool matureAllowed =
        ref.read(sensitiveContentProvider).access == MatureAccess.allowed;
    final bool includeNsfw = matureAllowed && await _shouldIncludeNsfw(query);
    if (!ref.mounted) {
      return null;
    }
    final MessageSearchQuery prepared = applyMatureContentToSearchQuery(
      query,
      matureAllowed: matureAllowed,
      includeNsfw: includeNsfw,
    );
    final MessageSearchPage page = await ref
        .read(messageSearchRepositoryProvider)
        .searchMessages(prepared);
    if (!ref.mounted) {
      return null;
    }
    return (query: prepared, page: page);
  }

  Future<bool> _shouldIncludeNsfw(MessageSearchQuery query) async {
    final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
    final Guild? guild = await _loadGuild(database, _searchGuildId(query));
    if (!ref.mounted) {
      return false;
    }
    if (guild?.nsfw ?? false) {
      return true;
    }
    if (await _channelNeedsNsfwFlag(
      database,
      channelId,
      fallbackGuild: guild,
    )) {
      return true;
    }
    for (final String filterChannelId in query.parsed.channelIds) {
      if (!ref.mounted) {
        return false;
      }
      if (filterChannelId == channelId) {
        continue;
      }
      if (await _channelNeedsNsfwFlag(
        database,
        filterChannelId,
        fallbackGuild: guild,
      )) {
        return true;
      }
    }
    return false;
  }

  String? _searchGuildId(MessageSearchQuery query) {
    final String? fromQuery = query.guildId?.trim();
    if (fromQuery != null && fromQuery.isNotEmpty) {
      return fromQuery;
    }
    final String? fromChannel = guildId?.trim();
    if (fromChannel != null && fromChannel.isNotEmpty) {
      return fromChannel;
    }
    return null;
  }

  Future<Guild?> _loadGuild(db.FluxerDatabase database, String? id) async {
    if (id == null || id.isEmpty) {
      return null;
    }
    final db.Server? row = await database.guildDao.getServerById(id);
    return row == null ? null : Guild.fromRow(row);
  }

  Future<bool> _channelNeedsNsfwFlag(
    db.FluxerDatabase database,
    String targetChannelId, {
    Guild? fallbackGuild,
  }) async {
    final db.Channel? channelRow = await database.channelDao.getChannelById(
      targetChannelId,
    );
    if (channelRow == null) {
      return false;
    }
    final Channel channel = Channel.fromRow(channelRow);
    Guild? channelGuild = fallbackGuild;
    if (channelGuild == null || channelGuild.id != channel.guildId) {
      channelGuild = await _loadGuild(database, channel.guildId);
    }
    Channel? parentCategory;
    final String? parentId = channel.parentId;
    if (parentId != null) {
      final db.Channel? parentRow = await database.channelDao.getChannelById(
        parentId,
      );
      if (parentRow != null) {
        final Channel parent = Channel.fromRow(parentRow);
        if (parent.isCategory) {
          parentCategory = parent;
        }
      }
    }
    return isMatureSearchChannel(
      channel: channel,
      guild: channelGuild,
      parentCategory: parentCategory,
    );
  }
}

const Object _unset = Object();

Duration channelSearchIndexingPollInterval(int pollCount) {
  final double millis =
      1500 * math.pow(1.25, math.max(0, pollCount)).toDouble();
  return Duration(milliseconds: math.min(millis, 5000).round());
}
