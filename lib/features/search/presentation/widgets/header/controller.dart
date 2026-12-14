import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/search/domain/autocomplete_mode.dart';
import 'package:fluxer_app/features/search/domain/filter_eligibility.dart';
import 'package:fluxer_app/features/search/domain/filter_option.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/suggestion_section.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/entries.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/host.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/keyboard.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/query_controller.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/selection.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/sources.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/submitter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/search/utils/filter_options.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchFieldController {
  HeaderSearchFieldController(this._ref, this._host) {
    sources = HeaderSearchSources(
      _ref,
      _host,
      onChanged: () {
        _host
          ..refresh()
          ..showSuggestions();
      },
    );
    submitter = HeaderSearchSubmitter(_ref, _host, sources);
    keyboard = HeaderSearchKeyboard(_ref, _host, this);
    query.addListener(_onQueryChanged);
  }

  final WidgetRef _ref;
  final HeaderSearchFieldHost _host;
  final ChannelSearchQueryController query = ChannelSearchQueryController();
  final HeaderSearchSelection selection = HeaderSearchSelection();
  late final HeaderSearchSources sources;
  late final HeaderSearchSubmitter submitter;
  late final HeaderSearchKeyboard keyboard;
  String _lastText = '';

  ChannelHeaderSearch get _notifier =>
      _ref.read(channelHeaderSearchProvider.notifier);

  SearchFilterEligibility get _eligibility => SearchFilterEligibility(
    isInGuildChannel: _host.guildId != null,
    hidePersonalInformation: _ref
        .read(streamerModeProvider)
        .shouldHidePersonalInformation,
  );

  void dispose() {
    sources.dispose();
    query
      ..removeListener(_onQueryChanged)
      ..dispose();
  }

  void bindContext() {
    _notifier.bindChannel(channelId: _host.channelId, guildId: _host.guildId);
    final String restored = _ref.read(channelHeaderSearchProvider).displayText;
    if (query.text != restored) {
      query.text = restored;
    }
  }

  void _onQueryChanged() {
    final String text = query.text;
    final bool textChanged = text != _lastText;
    _lastText = text;
    submitter.pruneHints(text);
    _notifier.updateDisplayText(text);
    if (textChanged) {
      selection
        ..suppressAutoOpen = false
        ..hasNavigated = false;
    }
    _updateMode();
    _host
      ..refresh()
      ..showSuggestions();
  }

  void _updateMode() => selection.resolve(
    focused: _host.hasFocus,
    word: query.currentWord,
    eligibility: _eligibility,
    onUserQuery: sources.scheduleUsers,
    onChannels: () => unawaited(sources.ensureChannelPool()),
  );

  void reopen() {
    _updateMode();
    _host.showSuggestions();
  }

  void reopenFromTap() {
    selection.suppressAutoOpen = false;
    _host.refresh();
    reopen();
  }

  void onFocusLost() {
    _host.hideSuggestions();
    selection
      ..mode = SearchAutocompleteMode.none
      ..activeFilter = null
      ..resetNavigation();
    _host.refresh();
  }

  List<HeaderSearchSuggestion> entries() {
    final String word = query.currentWord;
    final bool showsHistory = selection.mode == SearchAutocompleteMode.history;
    return HeaderSearchEntries(
      l10n: FluxerLocalizations.of(_host.context),
      mode: selection.mode,
      activeFilter: selection.activeFilter,
      word: word,
      filterTerm: selection.activeFilterTerm(word),
      eligibility: _eligibility,
      sources: sources,
      history: showsHistory
          ? submitter.history()
          : const <SearchHistoryEntry>[],
      historyDisplay: submitter.historyDisplay,
      onClearHistory: () => unawaited(_clearHistory()),
    ).build();
  }

  static List<int> selectableIndices(List<HeaderSearchSuggestion> entries) =>
      <int>[
        for (int i = 0; i < entries.length; i++)
          if (entries[i].selectable) i,
      ];

  void hover(int index, List<int> selectable) {
    selection.moveTo(selectable.indexOf(index));
    _host.refresh();
  }

  void applyEntry(HeaderSearchSuggestion entry) {
    bool submitAfter = true;
    switch (entry.section) {
      case SearchSuggestionSection.filters:
        _insertFilter(entry.filterKey ?? entry.label);
        submitAfter = false;
      case SearchSuggestionSection.history:
        _applyHistory(entry);
        return;
      case SearchSuggestionSection.users:
        final String tag = entry.value ?? entry.label;
        final String? userId = entry.userId;
        if (userId != null) {
          submitter.usersByTag[tag] = userId;
        }
        _replaceToken(entry.filterKey ?? 'from', tag);
      case SearchSuggestionSection.channels:
        final String name = (entry.value ?? entry.label).isEmpty
            ? FluxerLocalizations.of(
                _host.context,
              ).channelHeaderSearchUnnamedChannel
            : entry.value ?? entry.label;
        final String? channelId = entry.channelId;
        if (channelId != null) {
          submitter.channelsByName[name] = channelId;
        }
        _replaceToken(entry.filterKey ?? 'in', name);
      case SearchSuggestionSection.filterValues:
      case SearchSuggestionSection.dates:
        _replaceToken(
          entry.filterKey ?? selection.activeFilter?.key ?? 'has',
          entry.value ?? entry.label,
        );
    }
    selection
      ..setMode(SearchAutocompleteMode.none)
      ..resetNavigation();
    _host.refresh();
    if (submitAfter && query.text.trim().isNotEmpty) {
      unawaited(submit());
      return;
    }
    reopen();
  }

  void _replaceToken(String filterKey, String value) => query.replaceToken(
    syntax: '$filterKey:',
    tokenValue: value,
    addSpaceAfter: true,
  );

  void _insertFilter(String filterKey) {
    final SearchFilterOption? option = searchFilterOptionForKey(filterKey);
    if (option == null) {
      return;
    }
    query.replaceToken(
      syntax: option.syntaxLabel,
      tokenValue: '',
      addSpaceAfter: !option.needsValue,
    );
    if (!option.needsValue) {
      unawaited(submit());
    }
  }

  void _applyHistory(HeaderSearchSuggestion entry) {
    final String? historyText = entry.historyText;
    if (historyText == null) {
      return;
    }
    final (:String text, :SearchHistoryEntry? history) = submitter
        .restoreHistory(historyText);
    selection.suppressAutoOpen = true;
    query.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    if (history != null) {
      _notifier
        ..setScope(history.scope)
        ..setSort(history.sort);
    }
    selection.setMode(SearchAutocompleteMode.none);
    _host
      ..refresh()
      ..hideSuggestions();
    unawaited(submit());
  }

  void insertCurrentChannel() {
    final String channelId = _host.channelId;
    final String? name = sources.currentChannelName();
    if (name == null || name.isEmpty) {
      query.setClamped(query.text, query.text.length);
      return;
    }
    submitter.channelsByName[name] = channelId;
    selection.suppressAutoOpen = true;
    query.insertChannelFilter(
      name,
      isSameChannel: (String existing) =>
          submitter.channelsByName[existing] == channelId,
    );
  }

  Future<void> submit() async {
    final String text = query.text;
    final MessageSearchQuery built = await submitter.buildQuery(text);
    if (!_host.mounted) {
      return;
    }
    selection
      ..suppressAutoOpen = true
      ..setMode(SearchAutocompleteMode.none);
    _host
      ..refresh()
      ..hideSuggestions();
    if (built.hasSearchTerms) {
      await submitter.run(built, text);
    }
  }

  Future<void> _clearHistory() async {
    if (!await submitter.clearHistory() || !_host.mounted) {
      return;
    }
    selection.resetNavigation();
    _host.refresh();
    reopen();
  }

  void changeScope(MessageSearchScopeFilter scope) {
    _notifier.setScope(scope);
    sources.invalidate();
    if (query.text.trim().isNotEmpty ||
        submitter.hasTerms(query.text) ||
        _ref.read(channelHeaderSearchProvider).isActive) {
      unawaited(submit());
    }
  }

  void dismiss() {
    _host.hideSuggestions();
    selection
      ..suppressAutoOpen = true
      ..setMode(SearchAutocompleteMode.none);
    _host.refresh();
  }

  void clearText() {
    query.clear();
    submitter.clearHints();
  }

  void clear() {
    clearText();
    _notifier
      ..updateDisplayText('')
      ..closeSearch();
    unawaited(
      _ref
          .read(searchResultsProvider(_host.channelId, _host.guildId).notifier)
          .search(rawQuery: ''),
    );
    selection
      ..suppressAutoOpen = false
      ..position = -1;
    _host.refresh();
  }
}
