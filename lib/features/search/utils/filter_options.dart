import 'package:fluxer_app/features/search/domain/filter_eligibility.dart';
import 'package:fluxer_app/features/search/domain/filter_option.dart';
import 'package:fluxer_app/features/search/utils/query/filters.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';

const List<String> kSearchHasValues = <String>[
  'image',
  'video',
  'link',
  'file',
  'embed',
  'sound',
  'poll',
  'sticker',
  'forward',
];

const List<SearchFilterOption> kSearchFilterOptions = <SearchFilterOption>[
  SearchFilterOption(key: 'from', requiresValue: true),
  SearchFilterOption(key: '-from', requiresValue: true),
  SearchFilterOption(key: 'mentions', requiresValue: true),
  SearchFilterOption(key: '-mentions', requiresValue: true),
  SearchFilterOption(key: 'has', values: kSearchHasValues),
  SearchFilterOption(key: '-has', values: kSearchHasValues),
  SearchFilterOption(key: 'before', requiresValue: true),
  SearchFilterOption(key: 'on', requiresValue: true),
  SearchFilterOption(key: 'during', requiresValue: true),
  SearchFilterOption(key: 'after', requiresValue: true),
  SearchFilterOption(
    key: 'in',
    requiresValue: true,
    requiresGuild: true,
    dmEligible: true,
  ),
  SearchFilterOption(
    key: '-in',
    requiresValue: true,
    requiresGuild: true,
    dmEligible: true,
  ),
  SearchFilterOption(key: 'pinned', values: <String>['true', 'false']),
  SearchFilterOption(key: 'author-type', values: kSearchAuthorTypeValues),
  SearchFilterOption(key: 'link', requiresValue: true),
  SearchFilterOption(key: '-link', requiresValue: true),
  SearchFilterOption(key: 'filename', requiresValue: true),
  SearchFilterOption(key: '-filename', requiresValue: true),
  SearchFilterOption(key: 'ext', requiresValue: true),
  SearchFilterOption(key: '-ext', requiresValue: true),
  SearchFilterOption(
    key: 'sort',
    values: <String>['timestamp', 'relevance'],
    defaultValue: 'timestamp',
  ),
  SearchFilterOption(
    key: 'order',
    values: <String>['desc', 'asc'],
    defaultValue: 'desc',
  ),
];

const List<String> _kInlineFilterKeys = <String>[
  'from',
  'in',
  'has',
  'mentions',
];
const List<String> kSearchPlaintextFilterKeys = <String>[
  'from',
  'in',
  'mentions',
];
const int kSearchPlaintextSuggestionsPerFilter = 3;
const int _kMaxTypedFilters = 15;

SearchFilterOption? searchFilterOptionForKey(String key) {
  for (final SearchFilterOption option in kSearchFilterOptions) {
    if (option.key == key) {
      return option;
    }
  }
  return null;
}

bool isSearchFilterOptionEligible(
  SearchFilterOption option,
  SearchFilterEligibility eligibility,
) {
  if (!option.requiresGuild || eligibility.isInGuildChannel) {
    return true;
  }
  return option.dmEligible && !eligibility.hidePersonalInformation;
}

SearchFilterOption? matchingSearchFilterOption(String currentWord) {
  for (final SearchFilterOption option in kSearchFilterOptions) {
    if (currentWord.startsWith(option.syntaxLabel)) {
      return option;
    }
  }
  return null;
}

bool hasPartialSearchFilterMatch(String currentWord) =>
    kSearchFilterOptions.any(
      (SearchFilterOption option) =>
          option.syntaxLabel.contains(currentWord) ||
          option.key.contains(currentWord),
    );

List<SearchFilterOption> typedSearchFilterOptions(
  String currentWord,
  SearchFilterEligibility eligibility,
) {
  final String lower = currentWord.toLowerCase();
  final List<SearchFilterOption> filtered = kSearchFilterOptions.where((
    SearchFilterOption option,
  ) {
    if (!isSearchFilterOptionEligible(option, eligibility)) {
      return false;
    }
    if (currentWord.isEmpty) {
      return !option.isNegated;
    }
    final String syntax = option.syntaxLabel.toLowerCase();
    if (lower.startsWith('-')) {
      return (option.isNegated && lower == '-') ||
          lower.startsWith(syntax) ||
          (option.isNegated && syntax.startsWith(lower));
    }
    if (option.isNegated) {
      return false;
    }
    return syntax.contains(lower);
  }).toList();
  if (currentWord.isEmpty) {
    return filtered;
  }
  final List<SearchFilterOption> ranked = currentWord.startsWith('-')
      ? filtered
      : rankSearchSuggestions(
          filtered,
          currentWord,
          (SearchFilterOption option) => <String>[
            option.key,
            option.syntaxLabel,
          ],
        );
  return ranked.take(_kMaxTypedFilters).toList();
}

List<SearchFilterOption> inlineSearchFilterOptions(
  SearchFilterEligibility eligibility,
) => <SearchFilterOption>[
  for (final String key in _kInlineFilterKeys)
    if (searchFilterOptionForKey(key) case final option?
        when isSearchFilterOptionEligible(option, eligibility))
      option,
];

List<SearchFilterOption> historySearchFilterOptions(
  SearchFilterEligibility eligibility,
) {
  final List<SearchFilterOption> promoted = inlineSearchFilterOptions(
    eligibility,
  );
  final Set<String> promotedKeys = <String>{
    for (final SearchFilterOption option in promoted) option.key,
  };
  return <SearchFilterOption>[
    ...promoted,
    for (final SearchFilterOption option in kSearchFilterOptions)
      if (!option.isNegated &&
          !promotedKeys.contains(option.key) &&
          isSearchFilterOptionEligible(option, eligibility))
        option,
  ];
}
