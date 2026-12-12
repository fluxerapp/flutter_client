import 'package:dio/dio.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const String kBookmarkGuildId = '1100000000000000001';
const String kBookmarkChannelId = '1100000000000000002';
const String kBookmarkDmChannelId = '1100000000000000003';

Map<String, Object?> bookmarkAuthorJson({
  String id = '1200000000000000001',
  String username = 'ada',
  String? globalName = 'Ada Lovelace',
}) => <String, Object?>{
  'id': id,
  'username': username,
  'discriminator': '0',
  'global_name': globalName,
  'avatar': null,
  'avatar_color': null,
  'flags': 0,
};

BookmarkItem bookmarkFixture({
  required String id,
  String messageId = '1300000000000000001',
  String content = 'Remember to water the plants on Friday',
  String? name,
  bool available = true,
  bool? editedSinceSaved,
  bool? contentHidden,
  String snapshot = 'full',
  String? snapshotSource,
  DateTime? savedAt,
  DateTime? snapshotAt,
  DateTime? timestamp,
  String? guildId = kBookmarkGuildId,
  String channelId = kBookmarkChannelId,
  String channelName = 'general',
  String guildName = 'Plant Club',
  String? threadParentName,
  List<Map<String, Object?>> attachments = const <Map<String, Object?>>[],
  String? pollQuestion,
  bool includeMessage = true,
  Map<String, Object?>? author,
  List<Map<String, Object?>>? recipients,
  String originKind = 'guild',
}) {
  final DateTime sent = timestamp ?? DateTime.utc(2026, 3, 4, 10);
  return bookmarkFromJson(<String, Object?>{
    'id': id,
    'kind': 'message',
    'name': name,
    'tags': <String>[],
    'saved_at': (savedAt ?? sent).toIso8601String(),
    'snapshot_at': snapshotAt?.toIso8601String(),
    'snapshot': snapshot,
    'snapshot_source': snapshotSource,
    'source': <String, Object?>{
      'type': 'message',
      'guild_id': guildId,
      'channel_id': channelId,
      'message_id': messageId,
    },
    'available': available,
    'edited_since_saved': editedSinceSaved,
    'content_hidden': contentHidden,
    'message': !includeMessage || (contentHidden ?? false)
        ? null
        : <String, Object?>{
            'id': messageId,
            'channel_id': channelId,
            'author': author ?? bookmarkAuthorJson(),
            'type': 0,
            'flags': 0,
            'content': content,
            'timestamp': sent.toIso8601String(),
            'pinned': false,
            'mention_everyone': false,
            'tts': false,
            'mentions': <Object?>[],
            'mention_roles': <Object?>[],
            'attachments': attachments,
            'embeds': <Object?>[],
            'poll_question': pollQuestion,
          },
    'origin': <String, Object?>{
      'kind': originKind,
      'guild': guildId == null
          ? null
          : <String, Object?>{'id': guildId, 'name': guildName, 'icon': null},
      'channel': <String, Object?>{
        'id': channelId,
        'name': guildId == null ? null : channelName,
        'type': guildId == null ? 1 : 0,
      },
      'thread_parent': threadParentName == null
          ? null
          : <String, Object?>{
              'id': '1100000000000000009',
              'name': threadParentName,
              'type': 0,
            },
      'recipients': recipients,
    },
  });
}

Map<String, Object?> bookmarkFileJson({
  String id = '1400000000000000001',
  String filename = 'notes.pdf',
  bool withUrl = true,
}) => <String, Object?>{
  'id': id,
  'filename': filename,
  'size': 2048,
  'content_type': 'application/pdf',
  'url': withUrl ? 'https://cdn.example.test/$filename' : null,
  'proxy_url': withUrl ? 'https://media.example.test/$filename' : null,
  'flags': 0,
};

class FakeBookmarksApi implements sdk.FavoritesApi {
  FakeBookmarksApi({
    this.pages = const <List<BookmarkItem>>[],
    this.searchResults = const <BookmarkItem>[],
    this.searchPartial = false,
  });

  List<List<BookmarkItem>> pages;
  List<BookmarkItem> searchResults;
  bool searchPartial;
  bool failList = false;
  bool failChanges = false;
  int listCalls = 0;
  final List<String> removed = <String>[];
  final List<(String, Object?)> renamed = <(String, Object?)>[];
  final List<String> searches = <String>[];
  final List<sdk.Has?> searchHas = <sdk.Has?>[];

  @override
  Future<sdk.AnyFavoriteItemListResponse> listFavoriteItems({
    String? cursor,
    int? limit,
    String? kind,
  }) async {
    final int page = cursor == null ? 0 : int.parse(cursor);
    listCalls++;
    if (failList) {
      throw DioException(requestOptions: RequestOptions());
    }
    final List<BookmarkItem> items = page < pages.length
        ? pages[page]
        : const <BookmarkItem>[];
    return sdk.AnyFavoriteItemListResponse.fromJson(<String, dynamic>{
      'items': <Map<String, Object?>>[
        for (final BookmarkItem item in items) bookmarkJson(item),
      ],
      'next_cursor': page + 1 < pages.length ? '${page + 1}' : null,
    });
  }

  @override
  Future<sdk.AnyFavoritesSearchResponse> searchFavoriteItems({
    required String q,
    String? kind,
    int? limit,
    String? cursor,
    String? guildId,
    String? channelId,
    String? authorId,
    sdk.Has? has,
  }) async {
    searchHas.add(has);
    searches.add(q);
    return sdk.AnyFavoritesSearchResponse.fromJson(<String, dynamic>{
      'items': <Map<String, Object?>>[
        for (final BookmarkItem item in searchResults) bookmarkJson(item),
      ],
      'next_cursor': null,
      'partial': searchPartial,
      'scanned': searchResults.length,
    });
  }

  @override
  Future<void> unfavoriteItem({required String itemId}) async {
    if (failChanges) {
      throw DioException(requestOptions: RequestOptions());
    }
    removed.add(itemId);
  }

  @override
  Future<sdk.AnyFavoriteItemResponse> updateFavoriteItem({
    required String itemId,
    sdk.UpdateFavoriteItemRequest? body,
  }) async {
    final Map<String, Object?> patch =
        body?.toJson() ?? const <String, Object?>{};
    renamed.add((itemId, patch['name']));
    if (failChanges) {
      throw DioException(requestOptions: RequestOptions());
    }
    BookmarkItem? current;
    for (final List<BookmarkItem> page in pages) {
      for (final BookmarkItem item in page) {
        if (item.id == itemId) {
          current = item;
        }
      }
    }
    return sdk.AnyFavoriteItemResponse.fromJson(<String, dynamic>{
      ...bookmarkJson(current!),
      'name': patch['name'],
    });
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeBookmarksClient extends sdk.FluxerClient {
  FakeBookmarksClient(this.api) : super(Dio());

  final FakeBookmarksApi api;

  @override
  sdk.FavoritesApi get favorites => api;
}
