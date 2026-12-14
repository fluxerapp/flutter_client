import 'package:fluxer_app/features/search/domain/chip_filters.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/parse_context.dart';
import 'package:fluxer_app/features/search/domain/parse_hints.dart';
import 'package:fluxer_app/features/search/domain/parsed_params.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/utils/chip_filter_merge.dart';
import 'package:fluxer_app/features/search/utils/query/parser.dart';

class MessageSearchQuery {
  const MessageSearchQuery({
    required this.channelId,
    this.guildId,
    this.rawQuery = '',
    this.uiScope = MessageSearchScopeFilter.current,
    this.uiSort = MessageSearchSortFilter.newest,
    this.parsed = const ParsedSearchParams(),
    this.page = 1,
  });

  factory MessageSearchQuery.build({
    required String channelId,
    required String rawQuery,
    String? guildId,
    MessageSearchScopeFilter uiScope = MessageSearchScopeFilter.current,
    MessageSearchSortFilter uiSort = MessageSearchSortFilter.newest,
    SearchParseHints hints = const SearchParseHints(),
    SearchParseContext context = const SearchParseContext(),
    String? chipAuthorId,
    Set<MessageSearchContentFilter>? chipContentTypes,
    SearchChipFilters chipFilters = const SearchChipFilters(),
    int page = 1,
  }) {
    final ParsedSearchParams parsed =
        parseSearchQuery(
          rawQuery,
          hints: hints,
          context: context,
        ).mergeChipFilters(
          authorId: chipAuthorId,
          contentTypes: chipContentTypes,
          chips: chipFilters,
        );
    return MessageSearchQuery(
      channelId: channelId,
      guildId: guildId,
      rawQuery: rawQuery,
      uiScope: uiScope,
      uiSort: uiSort,
      parsed: parsed,
      page: page,
    );
  }

  final String channelId;
  final String? guildId;
  final String rawQuery;
  final MessageSearchScopeFilter uiScope;
  final MessageSearchSortFilter uiSort;
  final ParsedSearchParams parsed;
  final int page;

  String get authorId => parsed.authorIds.join(',');

  Set<MessageSearchContentFilter> get contentTypes => parsed.hasContentFilters;

  bool get isGuildContext => guildId?.trim().isNotEmpty ?? false;

  MessageSearchScopeFilter get scope => resolveMessageSearchScope(
    parsedScope: parsed.scope,
    activeScope: uiScope,
    isGuildChannel: isGuildContext,
  );

  MessageSearchSortFilter get sort =>
      switch ((parsed.sortBy, parsed.sortOrder)) {
        ('relevance', _) => MessageSearchSortFilter.relevance,
        ('timestamp', 'asc') => MessageSearchSortFilter.oldest,
        ('timestamp', _) => MessageSearchSortFilter.newest,
        _ => uiSort,
      };

  bool get hasSearchTerms => parsed.hasSearchTerms;

  List<String> get highlightTerms => <String>[
    ...?parsed.content?.split(RegExp(r'\s+')).where((String t) => t.isNotEmpty),
    ...parsed.exactPhrases.where((String t) => t.trim().isNotEmpty),
  ];

  MessageSearchQuery copyWith({
    String? channelId,
    Object? guildId = _unset,
    String? rawQuery,
    MessageSearchScopeFilter? uiScope,
    MessageSearchSortFilter? uiSort,
    ParsedSearchParams? parsed,
    int? page,
  }) {
    return MessageSearchQuery(
      channelId: channelId ?? this.channelId,
      guildId: guildId == _unset ? this.guildId : guildId as String?,
      rawQuery: rawQuery ?? this.rawQuery,
      uiScope: uiScope ?? this.uiScope,
      uiSort: uiSort ?? this.uiSort,
      parsed: parsed ?? this.parsed,
      page: page ?? this.page,
    );
  }
}

const Object _unset = Object();
