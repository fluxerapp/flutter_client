import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/search/data/history_repository.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/header_state.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/parse_context.dart';
import 'package:fluxer_app/features/search/domain/parse_hints.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/segment.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/host.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/sources.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/providers/repositories_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:fluxer_app/features/search/utils/date_format.dart';
import 'package:fluxer_app/features/search/utils/privacy.dart';
import 'package:fluxer_app/features/search/utils/query/tokenizer.dart';
import 'package:fluxer_app/features/search/utils/text_edit.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';

typedef HeaderSearchHistoryDisplay = ({
  String query,
  Map<String, String> usersByTag,
});

class HeaderSearchSubmitter {
  HeaderSearchSubmitter(this._ref, this._host, this._sources);

  final WidgetRef _ref;
  final HeaderSearchFieldHost _host;
  final HeaderSearchSources _sources;
  final Map<String, String> usersByTag = <String, String>{};
  final Map<String, String> channelsByName = <String, String>{};
  Map<String, String> _resolvedUserTags = const <String, String>{};

  String get contextKey =>
      searchContextKey(channelId: _host.channelId, guildId: _host.guildId);

  ChannelHeaderSearchState get _state => _ref.read(channelHeaderSearchProvider);

  SearchHistoryRepository? get _history =>
      _ref.read(searchHistoryRepositoryProvider).value;

  void pruneHints(String text) => pruneSearchHintMaps(
    query: text,
    usersByTag: usersByTag,
    channelsByName: channelsByName,
  );

  void clearHints() {
    usersByTag.clear();
    channelsByName.clear();
  }

  ({String text, SearchHistoryEntry? history}) restoreHistory(
    String historyText,
  ) {
    final SearchHistoryEntry? history = findHistory(historyText);
    final HeaderSearchHistoryDisplay display = history == null
        ? (query: historyText, usersByTag: const <String, String>{})
        : historyDisplay(history);
    usersByTag
      ..clear()
      ..addAll(display.usersByTag);
    channelsByName
      ..clear()
      ..addAll(history?.channelsByName ?? const <String, String>{});
    return (text: display.query, history: history);
  }

  SearchParseHints get _hints => SearchParseHints.fromSegments(
    const <SearchSegment>[],
    usersByTag: usersByTag,
    channelsByName: channelsByName,
  );

  SearchParseContext get _syncParseContext => SearchParseContext(
    currentUserId: _ref.read(currentUserIdProvider),
    resolveChannelByName: _sources.resolveChannelName,
    resolveUserByTag: (String tag) => _resolvedUserTags[tag],
    firstDayOfWeek: searchFirstDayOfWeek(_host.context),
  );

  Future<SearchParseContext> _parseContext(String text) async {
    final List<String> tags = searchUserFilterValues(text);
    try {
      final String? guildId = _host.guildId;
      if (guildId != null && tags.isNotEmpty) {
        await _ref
            .read(guildMentionMemberSearchProvider)
            .cachedMembersAfterGatewayQueries(guildId: guildId, queries: tags);
      }
      _resolvedUserTags = await _sources.loader.resolveUserTags(tags);
    } on Object {
      _resolvedUserTags = const <String, String>{};
    }
    return _syncParseContext;
  }

  MessageSearchQuery _build(
    String text, {
    required ChannelHeaderSearchState state,
    required SearchParseHints hints,
    required SearchParseContext context,
  }) => MessageSearchQuery.build(
    channelId: _host.channelId,
    guildId: _host.guildId,
    rawQuery: text,
    uiScope: state.scope,
    uiSort: state.sort,
    hints: hints,
    context: context,
  );

  Future<MessageSearchQuery> buildQuery(String text) async {
    final ChannelHeaderSearchState state = _state;
    final SearchParseHints hints = _hints;
    return _build(
      text,
      state: state,
      hints: hints,
      context: await _parseContext(text),
    );
  }

  bool hasTerms(String text) =>
      text.trim().isNotEmpty &&
      _build(
        text,
        state: _state,
        hints: _hints,
        context: _syncParseContext,
      ).hasSearchTerms;

  Future<void> run(MessageSearchQuery query, String text) async {
    _ref
        .read(channelHeaderSearchProvider.notifier)
        .activateSearch(channelId: _host.channelId, guildId: _host.guildId);
    await _ref
        .read(searchResultsProvider(_host.channelId, _host.guildId).notifier)
        .search(query: query);
    await _history?.addEntry(
      SearchHistoryEntry(
        contextKey: contextKey,
        displayText: text.trim(),
        authorId: query.authorId,
        scopeIndex: _state.scope.index,
        sortIndex: _state.sort.index,
        contentTypeIndices: <int>[
          for (final MessageSearchContentFilter filter in query.contentTypes)
            filter.index,
        ],
        timestampMs: DateTime.now().millisecondsSinceEpoch,
        usersByTag: Map<String, String>.from(usersByTag),
        channelsByName: Map<String, String>.from(channelsByName),
      ),
    );
  }

  List<SearchHistoryEntry> history() =>
      _history?.readForContext(contextKey) ?? const <SearchHistoryEntry>[];

  SearchHistoryEntry? findHistory(String displayText) {
    for (final SearchHistoryEntry entry in history()) {
      if (entry.displayText == displayText) {
        return entry;
      }
    }
    return null;
  }

  HeaderSearchHistoryDisplay historyDisplay(SearchHistoryEntry entry) {
    if (!_ref.read(streamerModeProvider).shouldHidePersonalInformation) {
      return (query: entry.displayText, usersByTag: entry.usersByTag);
    }
    return redactSearchQueryForStreamerMode(
      entry.displayText,
      usersByTag: entry.usersByTag,
    );
  }

  Future<bool> clearHistory() async {
    final SearchHistoryRepository? repo = _history;
    if (repo == null) {
      return false;
    }
    await repo.clearForContext(contextKey);
    return true;
  }
}
