import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:fluxer_app/features/search/utils/legacy_history.dart';
import 'package:fluxer_app/features/search/utils/tokens.dart';

class SearchHistoryEntry {
  const SearchHistoryEntry({
    required this.contextKey,
    required this.displayText,
    required this.authorId,
    required this.scopeIndex,
    required this.sortIndex,
    required this.contentTypeIndices,
    required this.timestampMs,
    this.channelIds = const <String>[],
    this.mentionIds = const <String>[],
    this.pinned,
    this.authorTypes = const <String>[],
    this.linkHostname,
    this.fileName,
    this.fileExtension,
    this.dateFilterKey,
    this.dateValue,
    this.usersByTag = const <String, String>{},
    this.channelsByName = const <String, String>{},
    this.text,
    this.tokens = const <SearchToken>[],
  });

  factory SearchHistoryEntry.fromQuery({
    required String contextKey,
    required String text,
    required List<SearchToken> tokens,
    required int scopeIndex,
    required int sortIndex,
    required int timestampMs,
  }) {
    final String trimmed = text.trim();
    return SearchHistoryEntry(
      contextKey: contextKey,
      displayText: serializeSearchQuery(text: trimmed, tokens: tokens),
      authorId: '',
      scopeIndex: scopeIndex,
      sortIndex: sortIndex,
      contentTypeIndices: const <int>[],
      timestampMs: timestampMs,
      usersByTag: <String, String>{
        for (final SearchToken token in tokens)
          if (token.kind.isUser) token.label ?? token.value: token.value,
      },
      channelsByName: <String, String>{
        for (final SearchToken token in tokens)
          if (token.kind == SearchTokenKind.channel)
            token.label ?? token.value: token.value,
      },
      text: trimmed,
      tokens: tokens,
    );
  }

  final String contextKey;
  final String displayText;
  final String authorId;
  final int scopeIndex;
  final int sortIndex;
  final List<int> contentTypeIndices;
  final int timestampMs;
  final List<String> channelIds;
  final List<String> mentionIds;

  MessageSearchScopeFilter get scope =>
      scopeIndex >= 0 && scopeIndex < MessageSearchScopeFilter.values.length
      ? MessageSearchScopeFilter.values[scopeIndex]
      : MessageSearchScopeFilter.current;

  MessageSearchSortFilter get sort =>
      sortIndex >= 0 && sortIndex < MessageSearchSortFilter.values.length
      ? MessageSearchSortFilter.values[sortIndex]
      : MessageSearchSortFilter.newest;
  final bool? pinned;
  final List<String> authorTypes;
  final String? linkHostname;
  final String? fileName;
  final String? fileExtension;
  final String? dateFilterKey;
  final String? dateValue;
  final Map<String, String> usersByTag;
  final Map<String, String> channelsByName;
  final String? text;
  final List<SearchToken> tokens;

  bool get isStructured => text != null;

  ({String text, List<SearchToken> tokens}) get query {
    final String? structuredText = text;
    if (structuredText != null) {
      return (text: structuredText, tokens: tokens);
    }
    return legacySearchHistoryQuery(this);
  }

  String get signature {
    final ({String text, List<SearchToken> tokens}) resolved = query;
    return searchQuerySignature(text: resolved.text, tokens: resolved.tokens);
  }

  bool refines(SearchHistoryEntry other) {
    if (contextKey != other.contextKey || signature == other.signature) {
      return false;
    }
    final ({String text, List<SearchToken> tokens}) mine = query;
    final ({String text, List<SearchToken> tokens}) theirs = other.query;
    final Set<String> myTokens = <String>{
      for (final SearchToken token in mine.tokens) token.signature,
    };
    return theirs.tokens.every(
          (SearchToken token) => myTokens.contains(token.signature),
        ) &&
        mine.text.trim().startsWith(theirs.text.trim());
  }

  bool get isEmpty {
    final ({String text, List<SearchToken> tokens}) resolved = query;
    return resolved.text.trim().isEmpty && resolved.tokens.isEmpty;
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'contextKey': contextKey,
    'displayText': displayText,
    'authorId': authorId,
    'scopeIndex': scopeIndex,
    'sortIndex': sortIndex,
    'contentTypeIndices': contentTypeIndices,
    'timestampMs': timestampMs,
    'channelIds': channelIds,
    'mentionIds': mentionIds,
    if (pinned != null) 'pinned': pinned,
    'authorTypes': authorTypes,
    if (linkHostname != null) 'linkHostname': linkHostname,
    if (fileName != null) 'fileName': fileName,
    if (fileExtension != null) 'fileExtension': fileExtension,
    if (dateFilterKey != null) 'dateFilterKey': dateFilterKey,
    if (dateValue != null) 'dateValue': dateValue,
    'usersByTag': usersByTag,
    'channelsByName': channelsByName,
    if (text != null) 'text': text,
    if (text != null)
      'tokens': tokens.map((SearchToken t) => t.toJson()).toList(),
  };

  factory SearchHistoryEntry.fromJson(Map<String, dynamic> json) {
    final Object? rawText = json['text'];
    final Object? rawTokens = json['tokens'];
    return SearchHistoryEntry(
      contextKey: normalizeSearchContextKey(
        json['contextKey'] as String? ?? '',
      ),
      displayText: json['displayText'] as String? ?? '',
      authorId: json['authorId'] as String? ?? '',
      scopeIndex: json['scopeIndex'] as int? ?? 0,
      sortIndex: json['sortIndex'] as int? ?? 0,
      contentTypeIndices:
          (json['contentTypeIndices'] as List<dynamic>?)
              ?.map((dynamic e) => e as int)
              .toList() ??
          const <int>[],
      timestampMs: json['timestampMs'] as int? ?? 0,
      channelIds:
          (json['channelIds'] as List<dynamic>?)
              ?.map((dynamic e) => e as String)
              .toList() ??
          const <String>[],
      mentionIds:
          (json['mentionIds'] as List<dynamic>?)
              ?.map((dynamic e) => e as String)
              .toList() ??
          const <String>[],
      pinned: json['pinned'] as bool?,
      authorTypes:
          (json['authorTypes'] as List<dynamic>?)
              ?.map((dynamic e) => e as String)
              .toList() ??
          const <String>[],
      linkHostname: json['linkHostname'] as String?,
      fileName: json['fileName'] as String?,
      fileExtension: json['fileExtension'] as String?,
      dateFilterKey: json['dateFilterKey'] as String?,
      dateValue: json['dateValue'] as String?,
      usersByTag: _readStringMap(json['usersByTag']),
      channelsByName: _readStringMap(json['channelsByName']),
      text: rawText is String ? rawText : null,
      tokens: rawTokens is List
          ? rawTokens
                .map(SearchToken.fromJson)
                .whereType<SearchToken>()
                .toList()
          : const <SearchToken>[],
    );
  }
}

Map<String, String> _readStringMap(Object? value) {
  if (value is! Map) {
    return const <String, String>{};
  }
  return value.map(
    (dynamic key, dynamic entry) =>
        MapEntry<String, String>(key.toString(), entry.toString()),
  );
}
