import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/daos/saved_message_dao.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/domain/list_state.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const int _kPageSize = 50;
const int _kSearchLimit = 25;
const Duration _kSearchDebounce = Duration(milliseconds: 120);

final NotifierProvider<BookmarkItemsNotifier, BookmarksState>
bookmarkItemsProvider = NotifierProvider<BookmarkItemsNotifier, BookmarksState>(
  BookmarkItemsNotifier.new,
);

int _newestFirst(BookmarkItem a, BookmarkItem b) =>
    compareSnowflakeIds(b.id, a.id);

List<BookmarkItem> _mergeNewestFirst(
  Iterable<BookmarkItem> current,
  Iterable<BookmarkItem> incoming,
) {
  final Map<String, BookmarkItem> byMessage = <String, BookmarkItem>{};
  for (final BookmarkItem item in <BookmarkItem>[...current, ...incoming]) {
    final BookmarkItem? existing = byMessage[item.source.messageId];
    if (existing == null || compareSnowflakeIds(item.id, existing.id) >= 0) {
      byMessage[item.source.messageId] = item;
    }
  }
  return byMessage.values.toList()..sort(_newestFirst);
}

class BookmarkItemsNotifier extends Notifier<BookmarksState> {
  int _listGeneration = 0;
  int _searchGeneration = 0;
  final Set<String> _removedWhileLoading = <String>{};
  List<BookmarkItem> _addedWhileLoading = <BookmarkItem>[];
  Timer? _searchTimer;

  sdk.FavoritesApi get _api => ref.read(fluxerClientProvider).favorites;

  @override
  BookmarksState build() {
    ref.watch(currentUserIdProvider);
    _listGeneration++;
    _searchGeneration++;
    _removedWhileLoading.clear();
    _addedWhileLoading = <BookmarkItem>[];
    _searchTimer?.cancel();
    ref.onDispose(() => _searchTimer?.cancel());
    return const BookmarksState();
  }

  Future<sdk.AnyFavoriteItemListResponseSavedMessageItemListResponse>
  _requestPage(String? cursor) async {
    final sdk.AnyFavoriteItemListResponse response = await _api
        .listFavoriteItems(kind: 'message', limit: _kPageSize, cursor: cursor);
    return response.toSavedMessageItemListResponse();
  }

  Future<void> load() async {
    final int generation = ++_listGeneration;
    _removedWhileLoading.clear();
    _addedWhileLoading = <BookmarkItem>[];
    state = state.copyWith(
      status: BookmarksListStatus.loading,
      loadingMore: false,
    );
    try {
      final sdk.AnyFavoriteItemListResponseSavedMessageItemListResponse page =
          await _requestPage(null);
      _pageLoaded(generation, page, append: false);
    } on Object catch (error, stackTrace) {
      talker.error('[Bookmarks] Failed to load', error, stackTrace);
      _pageFailed(generation, append: false);
    }
  }

  Future<void> ensureLoaded() async {
    if (state.status == BookmarksListStatus.idle) {
      await load();
    }
  }

  Future<void> loadMore() async {
    if (state.status != BookmarksListStatus.loaded ||
        state.loadingMore ||
        state.cursor == null) {
      return;
    }
    final int generation = _listGeneration;
    state = state.copyWith(loadingMore: true);
    try {
      final sdk.AnyFavoriteItemListResponseSavedMessageItemListResponse page =
          await _requestPage(state.cursor);
      _pageLoaded(generation, page, append: true);
    } on Object catch (error, stackTrace) {
      talker.error('[Bookmarks] Failed to load more', error, stackTrace);
      _pageFailed(generation, append: true);
    }
  }

  void _pageLoaded(
    int generation,
    sdk.AnyFavoriteItemListResponseSavedMessageItemListResponse page, {
    required bool append,
  }) {
    if (!ref.mounted || generation != _listGeneration) {
      return;
    }
    final List<BookmarkItem> fresh = <BookmarkItem>[
      for (final BookmarkItem item in page.items)
        if (!_removedWhileLoading.contains(item.id)) item,
    ];
    final List<BookmarkItem> items = append
        ? _mergeNewestFirst(state.items, fresh)
        : _mergeNewestFirst(_addedWhileLoading, fresh);
    _removedWhileLoading.clear();
    _addedWhileLoading = <BookmarkItem>[];
    state = state.copyWith(
      items: items,
      cursor: () => page.nextCursor,
      status: BookmarksListStatus.loaded,
      loadingMore: false,
    );
  }

  void _pageFailed(int generation, {required bool append}) {
    if (!ref.mounted || generation != _listGeneration) {
      return;
    }
    state = state.copyWith(
      loadingMore: false,
      status: append ? null : BookmarksListStatus.failed,
    );
  }

  void setQuery(String query) {
    state = state.copyWith(query: query);
    _runSearch();
  }

  void setOnlyWithFiles(bool value) {
    state = state.copyWith(onlyWithFiles: value);
    if (state.searchActive) {
      _runSearch();
    }
  }

  void closeView() {
    if (!ref.mounted) {
      return;
    }
    _cancelSearch();
    _searchGeneration++;
    state = state.copyWith(
      query: '',
      results: () => null,
      searching: false,
      partial: false,
    );
  }

  void _cancelSearch() {
    _searchTimer?.cancel();
    _searchTimer = null;
  }

  void _runSearch() {
    _cancelSearch();
    if (!state.searchActive) {
      _searchGeneration++;
      state = state.copyWith(
        results: () => null,
        searching: false,
        partial: false,
      );
      return;
    }
    final int generation = ++_searchGeneration;
    state = state.copyWith(searching: true);
    _searchTimer = Timer(_kSearchDebounce, () async {
      _searchTimer = null;
      try {
        final sdk.AnyFavoritesSearchResponse response = await _api
            .searchFavoriteItems(
              q: state.query.trim(),
              kind: 'message',
              limit: _kSearchLimit,
              has: state.onlyWithFiles ? sdk.Has.attachment : null,
            );
        if (!ref.mounted || generation != _searchGeneration) {
          return;
        }
        final sdk.AnyFavoritesSearchResponseSavedMessageSearchResponse page =
            response.toSavedMessageSearchResponse();
        state = state.copyWith(
          results: () => _mergeNewestFirst(const <BookmarkItem>[], page.items),
          partial: page.partial,
          searching: false,
        );
      } on Object catch (error, stackTrace) {
        talker.warning('[Bookmarks] Search failed: $error', stackTrace);
        if (ref.mounted && generation == _searchGeneration) {
          state = state.copyWith(searching: false);
        }
      }
    });
  }

  Future<void> remove(BookmarkItem item) async {
    final sdk.FavoritesApi api = _api;
    final SavedMessageDao saved = ref
        .read(fluxerDatabaseProvider)
        .savedMessageDao;
    removeIds(<String>[item.id]);
    try {
      await saved.removeSavedMessage(item.source.messageId);
      await api.unfavoriteItem(itemId: item.id);
    } on Object {
      await saved.addSavedMessage(item.source.messageId);
      if (ref.mounted) {
        upsert(item);
      }
      rethrow;
    }
  }

  Future<void> rename(BookmarkItem item, String name) async {
    final String label = name.trim();
    final String? next = label.isEmpty ? null : label;
    final sdk.FavoritesApi api = _api;
    replace(bookmarkWithName(item, next));
    try {
      final sdk.AnyFavoriteItemResponse response = await api.updateFavoriteItem(
        itemId: item.id,
        body: sdk.UpdateFavoriteItemRequest.patch(<String, Object?>{
          'name': next,
        }),
      );
      if (ref.mounted) {
        replace(bookmarkFromJson(response.toJson()));
      }
    } on Object {
      if (ref.mounted) {
        replace(item);
      }
      rethrow;
    }
  }

  void upsert(BookmarkItem item) {
    _removedWhileLoading.remove(item.id);
    if (state.status == BookmarksListStatus.loading) {
      _addedWhileLoading = _mergeNewestFirst(_addedWhileLoading, <BookmarkItem>[
        item,
      ]);
    }
    if (state.status == BookmarksListStatus.loaded) {
      state = state.copyWith(
        items: _mergeNewestFirst(state.items, <BookmarkItem>[item]),
      );
    }
  }

  void replace(BookmarkItem item) {
    List<BookmarkItem> swap(List<BookmarkItem> list) => <BookmarkItem>[
      for (final BookmarkItem entry in list)
        if (entry.id == item.id) item else entry,
    ];
    final List<BookmarkItem>? results = state.results;
    state = state.copyWith(
      items: swap(state.items),
      results: results == null ? null : () => swap(results),
    );
  }

  void removeIds(List<String> itemIds) {
    final Set<String> gone = itemIds.toSet();
    if (state.status == BookmarksListStatus.loading || state.loadingMore) {
      _removedWhileLoading.addAll(itemIds);
      _addedWhileLoading = <BookmarkItem>[
        for (final BookmarkItem item in _addedWhileLoading)
          if (!gone.contains(item.id)) item,
      ];
    }
    final List<BookmarkItem>? results = state.results;
    state = state.copyWith(
      items: <BookmarkItem>[
        for (final BookmarkItem item in state.items)
          if (!gone.contains(item.id)) item,
      ],
      results: results == null
          ? null
          : () => <BookmarkItem>[
              for (final BookmarkItem item in results)
                if (!gone.contains(item.id)) item,
            ],
    );
  }

  void _markUnavailable(bool Function(BookmarkItem item) matches) {
    List<BookmarkItem> update(List<BookmarkItem> list) {
      if (!list.any((BookmarkItem item) => item.available && matches(item))) {
        return list;
      }
      return <BookmarkItem>[
        for (final BookmarkItem item in list)
          if (item.available && matches(item))
            bookmarkWithoutLiveParts(item)
          else
            item,
      ];
    }

    final List<BookmarkItem>? results = state.results;
    state = state.copyWith(
      items: update(state.items),
      results: results == null ? null : () => update(results),
    );
  }

  void markMessagesGone(Iterable<String> messageIds) {
    final Set<String> gone = messageIds.toSet();
    _markUnavailable(
      (BookmarkItem item) => gone.contains(item.source.messageId),
    );
  }

  void markChannelGone(String channelId) => _markUnavailable(
    (BookmarkItem item) => item.source.channelId == channelId,
  );

  void markGuildGone(String guildId) =>
      _markUnavailable((BookmarkItem item) => item.source.guildId == guildId);

  void invalidate() {
    _listGeneration++;
    _searchGeneration++;
    _cancelSearch();
    _removedWhileLoading.clear();
    _addedWhileLoading = <BookmarkItem>[];
    state = BookmarksState(
      query: state.query,
      onlyWithFiles: state.onlyWithFiles,
    );
  }
}
