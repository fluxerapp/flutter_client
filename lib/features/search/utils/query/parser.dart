import 'package:fluxer_app/features/search/domain/date_period.dart';
import 'package:fluxer_app/features/search/domain/parse_context.dart';
import 'package:fluxer_app/features/search/domain/parse_hints.dart';
import 'package:fluxer_app/features/search/domain/parsed_params.dart';
import 'package:fluxer_app/features/search/domain/query_token.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/tokenized_query.dart';
import 'package:fluxer_app/features/search/utils/query/date_parser.dart';
import 'package:fluxer_app/features/search/utils/query/date_words.dart';
import 'package:fluxer_app/features/search/utils/query/filters.dart';
import 'package:fluxer_app/features/search/utils/query/id_resolution.dart';
import 'package:fluxer_app/features/search/utils/query/quoting.dart';
import 'package:fluxer_app/features/search/utils/query/tokenizer.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';

typedef _ListField =
    ParsedSearchParams Function(ParsedSearchParams params, List<String> values);

ParsedSearchParams parseSearchQuery(
  String query, {
  SearchParseHints hints = const SearchParseHints(),
  SearchParseContext context = const SearchParseContext(),
}) {
  final TokenizedSearchQuery tokenized = tokenizeSearchQuery(query);

  ParsedSearchParams params = const ParsedSearchParams();
  if (tokenized.content.isNotEmpty) {
    params = params.copyWith(content: tokenized.content);
  }
  if (tokenized.exactPhrases.isNotEmpty) {
    params = params.copyWith(exactPhrases: tokenized.exactPhrases);
  }

  for (final SearchQueryToken token in tokenized.tokens) {
    params = _applyToken(params, token, hints: hints, context: context);
  }
  return params;
}

ParsedSearchParams applySearchDateFilter(
  ParsedSearchParams params, {
  required String key,
  required String value,
  int firstDayOfWeek = DateTime.monday,
}) {
  final DateTime now = DateTime.now();
  SearchDatePeriod? resolve(String input) =>
      resolveSearchDatePeriod(input, now: now, firstDayOfWeek: firstDayOfWeek);

  if (value.contains('..')) {
    final List<String> parts = value.split('..');
    final SearchDatePeriod? lower = resolve(parts[0]);
    final SearchDatePeriod? upper = resolve(parts[1]);
    if (lower == null || upper == null) {
      return params;
    }
    return params.copyWith(
      minId: snowflakeFromDateTime(lower.start),
      maxId: snowflakeFromDateTime(upper.end),
    );
  }
  final SearchDatePeriod? period = resolve(value);
  if (period == null) {
    return params;
  }
  return switch (canonicalSearchFilterKey(key)) {
    'before' => params.copyWith(maxId: snowflakeFromDateTime(period.start)),
    'after' => params.copyWith(minId: snowflakeFromDateTime(period.end)),
    _ => params.copyWith(
      minId: snowflakeFromDateTime(period.start),
      maxId: snowflakeFromDateTime(
        period.end.isAfter(period.start)
            ? period.end
            : addSearchDays(startOfSearchDay(period.start), 1),
      ),
    ),
  };
}

ParsedSearchParams _applyToken(
  ParsedSearchParams params,
  SearchQueryToken token, {
  required SearchParseHints hints,
  required SearchParseContext context,
}) {
  final String key = token.key == 'on' ? 'during' : token.key;
  final bool exclude = key.startsWith('-') || token.exclude;
  final String value = token.value;
  final List<String> csv = splitSearchCsv(value);

  switch (normalizeSearchFilterKey(key)) {
    case 'from':
      return _addValues(
        params,
        _resolveAll(
          csv,
          (String tag) => resolveSearchUserId(tag, hints, context),
        ),
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(authorIds: _append(p.authorIds, v)),
        excluded: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(excludeAuthorIds: _append(p.excludeAuthorIds, v)),
      );
    case 'mentions':
      return _applyMentions(params, csv, exclude, hints, context);
    case 'in':
      return _addValues(
        params,
        _resolveAll(
          csv,
          (String name) => resolveSearchChannelId(name, hints, context),
        ),
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(channelIds: _append(p.channelIds, v)),
        excluded: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(excludeChannelIds: _append(p.excludeChannelIds, v)),
      );
    case 'has':
      return _addValues(
        params,
        _plainCsv(value).map(normalizeSearchHasValue).whereType<String>(),
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(has: _append(p.has, v)),
        excluded: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(excludeHas: _append(p.excludeHas, v)),
      );
    case 'pinned':
      final bool? pinned = parseSearchBoolean(value);
      return pinned == null ? params : params.copyWith(pinned: pinned);
    case 'author-type':
      final List<String> types = _plainCsv(value)
          .map((String item) => item.toLowerCase())
          .where(kSearchAuthorTypeValues.contains)
          .toList();
      return params.copyWith(authorTypes: _append(params.authorTypes, types));
    case 'sort':
      final String field = normalizeSearchToken(value);
      return kSearchSortFields.contains(field)
          ? params.copyWith(sortBy: field)
          : params;
    case 'order':
      final String order = normalizeSearchToken(value);
      return kSearchSortOrders.contains(order)
          ? params.copyWith(sortOrder: order)
          : params;
    case 'mature':
      final bool? mature = parseSearchStrictBoolean(value);
      return mature == null ? params : params.copyWith(includeNsfw: mature);
    case 'embed-type':
      return _addValues(
        params,
        csv
            .map((String item) => item.toLowerCase())
            .where(kSearchEmbedTypeValues.contains),
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(embedTypes: _append(p.embedTypes, v)),
        excluded: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(excludeEmbedTypes: _append(p.excludeEmbedTypes, v)),
      );
    case 'embed-provider':
      return _addValues(
        params,
        csv,
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(embedProviders: _append(p.embedProviders, v)),
        excluded: (ParsedSearchParams p, List<String> v) => p.copyWith(
          excludeEmbedProviders: _append(p.excludeEmbedProviders, v),
        ),
      );
    case 'link':
      return _addValues(
        params,
        csv.map(normalizeSearchHostname).whereType<String>(),
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(linkHostnames: _append(p.linkHostnames, v)),
        excluded: (ParsedSearchParams p, List<String> v) => p.copyWith(
          excludeLinkHostnames: _append(p.excludeLinkHostnames, v),
        ),
      );
    case 'filename':
      return _addValues(
        params,
        csv,
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) =>
            p.copyWith(attachmentFilenames: _append(p.attachmentFilenames, v)),
        excluded: (ParsedSearchParams p, List<String> v) => p.copyWith(
          excludeAttachmentFilenames: _append(p.excludeAttachmentFilenames, v),
        ),
      );
    case 'ext':
      return _addValues(
        params,
        csv.map(normalizeSearchExtension).whereType<String>(),
        exclude: exclude,
        include: (ParsedSearchParams p, List<String> v) => p.copyWith(
          attachmentExtensions: _append(p.attachmentExtensions, v),
        ),
        excluded: (ParsedSearchParams p, List<String> v) => p.copyWith(
          excludeAttachmentExtensions: _append(
            p.excludeAttachmentExtensions,
            v,
          ),
        ),
      );
    case 'scope':
      for (final String item in csv) {
        final MessageSearchScopeFilter? scope =
            MessageSearchScopeFilter.fromToken(item);
        if (scope != null) {
          return params.copyWith(scope: scope);
        }
      }
      return params;
    case 'last':
      final Duration? duration = parseSearchDuration(value);
      return duration == null
          ? params
          : params.copyWith(
              minId: snowflakeFromDateTime(DateTime.now().subtract(duration)),
            );
    case 'beforeid':
      final String id = value.trim();
      return id.isEmpty ? params : params.copyWith(maxId: id);
    case 'afterid':
      final String id = value.trim();
      return id.isEmpty ? params : params.copyWith(minId: id);
    case 'any':
      return params.copyWith(contents: _append(params.contents, csv));
    case 'before' || 'after' || 'during':
      return applySearchDateFilter(
        params,
        key: key,
        value: value,
        firstDayOfWeek: context.firstDayOfWeek,
      );
  }
  return params;
}

ParsedSearchParams _applyMentions(
  ParsedSearchParams params,
  List<String> values,
  bool exclude,
  SearchParseHints hints,
  SearchParseContext context,
) {
  ParsedSearchParams result = params;
  final List<String> ids = <String>[];
  for (final String value in values) {
    final String lower = value.toLowerCase();
    if (lower == 'everyone' || lower == 'here') {
      result = result.copyWith(mentionEveryone: true);
      continue;
    }
    final String? id = resolveSearchUserId(value, hints, context);
    if (id != null) {
      ids.add(id);
    }
  }
  return _addValues(
    result,
    ids,
    exclude: exclude,
    include: (ParsedSearchParams p, List<String> v) =>
        p.copyWith(mentions: _append(p.mentions, v)),
    excluded: (ParsedSearchParams p, List<String> v) =>
        p.copyWith(excludeMentions: _append(p.excludeMentions, v)),
  );
}

ParsedSearchParams _addValues(
  ParsedSearchParams params,
  Iterable<String> values, {
  required bool exclude,
  required _ListField include,
  required _ListField excluded,
}) {
  final List<String> list = values.toList();
  if (list.isEmpty) {
    return params;
  }
  return exclude ? excluded(params, list) : include(params, list);
}

List<String> _append(List<String> current, List<String> values) {
  if (values.isEmpty) {
    return current;
  }
  return <String>{...current, ...values}.toList();
}

Iterable<String> _plainCsv(String value) => value
    .split(',')
    .map((String item) => item.trim())
    .where((String item) => item.isNotEmpty);

List<String> _resolveAll(
  List<String> values,
  String? Function(String value) resolve,
) => values.map(resolve).whereType<String>().toList();
