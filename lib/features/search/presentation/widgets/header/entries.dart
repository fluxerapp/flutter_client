import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/search/data/history_repository.dart';
import 'package:fluxer_app/features/search/domain/autocomplete_mode.dart';
import 'package:fluxer_app/features/search/domain/channel_candidate.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/filter_eligibility.dart';
import 'package:fluxer_app/features/search/domain/filter_option.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/suggestion_section.dart';
import 'package:fluxer_app/features/search/domain/user_candidate.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/sources.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/submitter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/search/utils/date_format.dart';
import 'package:fluxer_app/features/search/utils/filter_options.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/features/search/utils/privacy.dart';
import 'package:fluxer_app/features/search/utils/query/date_words.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';

class HeaderSearchEntries {
  const HeaderSearchEntries({
    required this.l10n,
    required this.mode,
    required this.activeFilter,
    required this.word,
    required this.filterTerm,
    required this.eligibility,
    required this.sources,
    required this.history,
    required this.historyDisplay,
    required this.onClearHistory,
  });

  static const int _kMaxValueSuggestions = 12;
  static const int _kMaxDateWordSuggestions = 10;

  final FluxerLocalizations l10n;
  final SearchAutocompleteMode mode;
  final SearchFilterOption? activeFilter;
  final String word;
  final String filterTerm;
  final SearchFilterEligibility eligibility;
  final HeaderSearchSources sources;
  final List<SearchHistoryEntry> history;
  final HeaderSearchHistoryDisplay Function(SearchHistoryEntry entry)
  historyDisplay;
  final VoidCallback onClearHistory;

  List<HeaderSearchSuggestion> build() => switch (mode) {
    SearchAutocompleteMode.filters => _filters(
      typedSearchFilterOptions(word, eligibility),
    ),
    SearchAutocompleteMode.history => <HeaderSearchSuggestion>[
      ..._filters(historySearchFilterOptions(eligibility)),
      ..._history(),
    ],
    SearchAutocompleteMode.users => _sectioned(
      SearchSuggestionSection.users,
      l10n.channelHeaderSearchUsersTitle,
      PhosphorIconsFill.magnifyingGlass,
      _users(_kMaxValueSuggestions, activeFilter?.key ?? 'from'),
    ),
    SearchAutocompleteMode.channels => _sectioned(
      SearchSuggestionSection.channels,
      l10n.channelHeaderSearchChannelsTitle,
      PhosphorIconsBold.hash,
      _channels(filterTerm, _kMaxValueSuggestions, activeFilter?.key ?? 'in'),
    ),
    SearchAutocompleteMode.filterValues => _sectioned(
      SearchSuggestionSection.filterValues,
      l10n.channelHeaderSearchValuesTitle,
      PhosphorIconsFill.funnel,
      _values(),
    ),
    SearchAutocompleteMode.dates => _sectioned(
      SearchSuggestionSection.dates,
      l10n.channelHeaderSearchDatesTitle,
      PhosphorIconsFill.calendar,
      _dates(),
    ),
    SearchAutocompleteMode.plaintext => _plaintext(),
    SearchAutocompleteMode.none => const <HeaderSearchSuggestion>[],
  };

  List<HeaderSearchSuggestion> _sectioned(
    SearchSuggestionSection section,
    String title,
    IconData icon,
    List<HeaderSearchSuggestion> items,
  ) {
    if (items.isEmpty) {
      return const <HeaderSearchSuggestion>[];
    }
    return <HeaderSearchSuggestion>[
      HeaderSearchSuggestion.header(section: section, label: title, icon: icon),
      ...items,
    ];
  }

  List<HeaderSearchSuggestion> _filters(Iterable<SearchFilterOption> options) =>
      _sectioned(
        SearchSuggestionSection.filters,
        l10n.channelHeaderSearchFiltersTitle,
        PhosphorIconsFill.funnel,
        <HeaderSearchSuggestion>[
          for (final SearchFilterOption option in options)
            HeaderSearchSuggestion(
              section: SearchSuggestionSection.filters,
              label: option.syntaxLabel,
              subtitle: searchFilterDescription(l10n, option.key),
              filterKey: option.key,
            ),
        ],
      );

  String _streamerSafe(String value) => eligibility.hidePersonalInformation
      ? truncateNameForStreamerMode(value)
      : value;

  List<HeaderSearchSuggestion> _users(int limit, String filterKey) =>
      <HeaderSearchSuggestion>[
        for (final SearchUserCandidate user in sources.users.take(limit))
          HeaderSearchSuggestion(
            section: SearchSuggestionSection.users,
            label: _streamerSafe(user.displayName),
            subtitle: _streamerSafe(user.tag),
            userId: user.id,
            avatarImageUrl: FluxerMediaUrl.userAvatar(
              userId: user.id,
              hash: user.avatar,
            ),
            avatarColor: user.avatarColor,
            value: _streamerSafe(user.tag),
            filterKey: filterKey,
          ),
      ];

  List<HeaderSearchSuggestion> _channels(
    String term,
    int limit,
    String filterKey,
  ) => <HeaderSearchSuggestion>[
    for (final SearchChannelCandidate channel in sources.channelSuggestions(
      term,
      limit,
    ))
      HeaderSearchSuggestion(
        section: SearchSuggestionSection.channels,
        label: channel.name,
        channelType: channel.type,
        channelId: channel.id,
        value: channel.name,
        filterKey: filterKey,
      ),
  ];

  List<HeaderSearchSuggestion> _history() {
    if (history.isEmpty) {
      return const <HeaderSearchSuggestion>[];
    }
    return <HeaderSearchSuggestion>[
      HeaderSearchSuggestion.header(
        section: SearchSuggestionSection.history,
        label: l10n.channelHeaderSearchRecentTitle,
        icon: PhosphorIconsFill.clockCounterClockwise,
        sectionActionLabel: l10n.channelHeaderSearchClearHistory,
        onSectionAction: onClearHistory,
      ),
      for (final SearchHistoryEntry entry in history.take(
        kSearchHistoryDisplayLimit,
      ))
        HeaderSearchSuggestion(
          section: SearchSuggestionSection.history,
          label: historyDisplay(entry).query,
          historyText: entry.displayText,
        ),
    ];
  }

  List<HeaderSearchSuggestion> _values() {
    final SearchFilterOption? filter = activeFilter;
    final List<String>? values = filter?.values;
    if (filter == null || values == null) {
      return const <HeaderSearchSuggestion>[];
    }
    final bool isHas = filter.baseKey == 'has';
    MessageSearchContentFilter? content(String value) =>
        isHas ? MessageSearchContentFilter.fromHasValue(value) : null;
    String label(String value) => switch (content(value)) {
      final MessageSearchContentFilter type => searchContentLabel(l10n, type),
      null => value,
    };
    String? description(String value) => switch (content(value)) {
      final MessageSearchContentFilter type => searchContentDescription(
        l10n,
        type,
      ),
      null => null,
    };
    return <HeaderSearchSuggestion>[
      for (final String value in rankSearchSuggestions(
        values,
        filterTerm,
        (String value) => <String>[value, label(value)],
        getDetails: (String value) => <String>[?description(value)],
      ))
        HeaderSearchSuggestion(
          section: SearchSuggestionSection.filterValues,
          label: label(value),
          subtitle: description(value),
          value: value,
          isDefault: filter.defaultValue == value,
          filterKey: filter.key,
        ),
    ];
  }

  List<HeaderSearchSuggestion> _dates() {
    final String term = filterTerm.trim();
    final String filterKey = activeFilter?.key ?? 'before';
    HeaderSearchSuggestion entry(String label, String value) =>
        HeaderSearchSuggestion(
          section: SearchSuggestionSection.dates,
          label: label,
          value: value,
          filterKey: filterKey,
        );
    if (term.isNotEmpty) {
      return <HeaderSearchSuggestion>[
        for (final String word in matchSearchDateWords(
          term,
          _kMaxDateWordSuggestions,
        ))
          entry(word, word),
      ];
    }
    final DateTime now = DateTime.now();
    return <HeaderSearchSuggestion>[
      entry(l10n.channelSearchDateToday, formatSearchDate(now)),
      entry(
        l10n.channelSearchDateYesterday,
        formatSearchDate(DateTime(now.year, now.month, now.day - 1)),
      ),
      entry(l10n.channelSearchDateNow, formatSearchDateTime(now)),
    ];
  }

  List<HeaderSearchSuggestion> _plaintext() {
    final String term = word.trim();
    if (term.isEmpty) {
      return const <HeaderSearchSuggestion>[];
    }
    final List<HeaderSearchSuggestion> entries = <HeaderSearchSuggestion>[];
    for (final String key in kSearchPlaintextFilterKeys) {
      final SearchFilterOption? option = searchFilterOptionForKey(key);
      if (option == null ||
          !isSearchFilterOptionEligible(option, eligibility)) {
        continue;
      }
      final bool isChannel = key == 'in';
      entries.addAll(
        _sectioned(
          isChannel
              ? SearchSuggestionSection.channels
              : SearchSuggestionSection.users,
          option.syntaxLabel,
          PhosphorIconsFill.magnifyingGlass,
          isChannel
              ? _channels(term, kSearchPlaintextSuggestionsPerFilter, key)
              : _users(kSearchPlaintextSuggestionsPerFilter, key),
        ),
      );
    }
    if (entries.isNotEmpty) {
      return entries;
    }
    return _filters(inlineSearchFilterOptions(eligibility));
  }
}
