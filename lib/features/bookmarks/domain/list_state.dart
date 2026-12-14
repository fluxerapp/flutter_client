import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';

enum BookmarksListStatus { idle, loading, loaded, failed }

const int _kSearchMinLength = 2;

class BookmarksState {
  const BookmarksState({
    this.items = const <BookmarkItem>[],
    this.status = BookmarksListStatus.idle,
    this.cursor,
    this.loadingMore = false,
    this.query = '',
    this.onlyWithFiles = false,
    this.results,
    this.searching = false,
    this.partial = false,
  });

  final List<BookmarkItem> items;
  final BookmarksListStatus status;
  final String? cursor;
  final bool loadingMore;
  final String query;
  final bool onlyWithFiles;
  final List<BookmarkItem>? results;
  final bool searching;
  final bool partial;

  bool get searchActive => query.trim().length >= _kSearchMinLength;

  List<BookmarkItem> get visible {
    if (searchActive) {
      return results ?? const <BookmarkItem>[];
    }
    if (!onlyWithFiles) {
      return items;
    }
    return items.where(bookmarkHasFiles).toList(growable: false);
  }

  bool get hasMore => !searchActive && cursor != null;

  BookmarkItem? find(String itemId) {
    for (final BookmarkItem item in items) {
      if (item.id == itemId) {
        return item;
      }
    }
    for (final BookmarkItem item in results ?? const <BookmarkItem>[]) {
      if (item.id == itemId) {
        return item;
      }
    }
    return null;
  }

  BookmarksState copyWith({
    List<BookmarkItem>? items,
    BookmarksListStatus? status,
    String? Function()? cursor,
    bool? loadingMore,
    String? query,
    bool? onlyWithFiles,
    List<BookmarkItem>? Function()? results,
    bool? searching,
    bool? partial,
  }) => BookmarksState(
    items: items ?? this.items,
    status: status ?? this.status,
    cursor: cursor == null ? this.cursor : cursor(),
    loadingMore: loadingMore ?? this.loadingMore,
    query: query ?? this.query,
    onlyWithFiles: onlyWithFiles ?? this.onlyWithFiles,
    results: results == null ? this.results : results(),
    searching: searching ?? this.searching,
    partial: partial ?? this.partial,
  );
}
