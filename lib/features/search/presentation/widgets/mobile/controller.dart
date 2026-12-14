import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/search/domain/active_filter.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_tab.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/history_recorder.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/parse_context_builder.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/search/utils/autocomplete.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:fluxer_app/features/search/utils/tokens.dart';
import 'package:fluxer_app/features/search/utils/typed_filter.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchMobileController extends ChangeNotifier {
  ChannelSearchMobileController({
    required WidgetRef ref,
    required this.channelId,
    required this.guildId,
    required int Function() firstDayOfWeek,
  }) : _ref = ref,
       _parseContext = ChannelSearchParseContextBuilder(
         ref,
         isGuild: guildId?.isNotEmpty ?? false,
         firstDayOfWeek: firstDayOfWeek,
       ),
       _history = ChannelSearchHistoryRecorder(
         ref,
         contextKey: searchContextKey(channelId: channelId, guildId: guildId),
       ) {
    final SearchResultsState existing = ref.read(provider);
    _lastText = existing.hasSearched ? existing.query.rawQuery : '';
    _scope = existing.query.uiScope;
    _sort = existing.query.uiSort;
    textController = TextEditingController(text: _lastText)
      ..addListener(_onTextChanged);
  }

  static const Duration _kTypingDebounce = Duration(milliseconds: 300);

  final WidgetRef _ref;
  final String channelId;
  final String? guildId;
  final ChannelSearchParseContextBuilder _parseContext;
  final ChannelSearchHistoryRecorder _history;
  late final TextEditingController textController;
  final FocusNode focusNode = FocusNode();

  List<SearchToken> _tokens = const <SearchToken>[];
  SearchResultTab _tab = SearchResultTab.messages;
  late MessageSearchScopeFilter _scope;
  late MessageSearchSortFilter _sort;
  SearchActiveFilter? _activeFilter;
  Timer? _debounce;
  bool _typingPending = false;
  late String _lastText;
  String? _lastSearchSignature;
  bool _disposed = false;

  SearchResultsProvider get provider =>
      searchResultsProvider(channelId, guildId);

  List<SearchToken> get tokens => _tokens;
  SearchResultTab get tab => _tab;
  MessageSearchScopeFilter get scope => _scope;
  MessageSearchSortFilter get sort => _sort;
  SearchActiveFilter? get activeFilter => _activeFilter;
  bool get typingPending => _typingPending;

  bool get isGuild => guildId?.isNotEmpty ?? false;

  String get contextKey => _history.contextKey;

  bool get hidesPersonalInformation =>
      _ref.read(streamerModeProvider).shouldHidePersonalInformation;

  String get _committedText {
    final SearchActiveFilter? active = _activeFilter;
    if (active == null) {
      return textController.text.trim();
    }
    return removeSearchRange(
      textController.value,
      active.start,
      active.end,
    ).text.trim();
  }

  bool get hasQuery => _committedText.isNotEmpty || _tokens.isNotEmpty;

  bool get _showsSettledResults =>
      isSettled(_ref.read(provider)) &&
      _lastSearchSignature == _searchSignature;

  bool isSettled(SearchResultsState state) =>
      !_typingPending &&
      state.hasSearched &&
      !state.isSearching &&
      !state.indexing &&
      !state.hasFailure &&
      !state.isUnsearchable;

  String get _searchSignature => <String>[
    searchQuerySignature(
      text: _committedText,
      tokens: <SearchToken>[..._tokens, ?_tab.filter],
    ),
    '${_scope.index}',
    '${_sort.index}',
  ].join('|');

  @override
  void dispose() {
    _disposed = true;
    _debounce?.cancel();
    textController
      ..removeListener(_onTextChanged)
      ..dispose();
    focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final SearchActiveFilter? active = searchActiveFilter(
      textController.value,
      isGuildChannel: isGuild,
      hidePersonalInformation: hidesPersonalInformation,
    );
    final bool textChanged = textController.text != _lastText;
    _lastText = textController.text;
    if (textChanged) {
      final String text = _lastText;
      unawaited(
        _parseContext.resolveTypedUsers(
          text,
          isCurrent: () => !_disposed && text == _lastText,
        ),
      );
    }
    if (active?.kind != _activeFilter?.kind ||
        active?.query != _activeFilter?.query ||
        textChanged) {
      _activeFilter = active;
      notifyListeners();
    }
    if (!textChanged) {
      return;
    }
    if (active != null) {
      _debounce?.cancel();
      _typingPending = false;
      return;
    }
    _scheduleSearch();
  }

  MessageSearchQuery _buildQuery() {
    final SearchToken? tabFilter = _tab.filter;
    return MessageSearchQuery.build(
      channelId: channelId,
      guildId: guildId,
      rawQuery: _committedText,
      uiScope: _scope,
      uiSort: _sort,
      context: _parseContext.build(),
      chipFilters: searchChipFiltersForTokens(
        _tokens,
        extra: <SearchToken>[?tabFilter],
      ),
    );
  }

  void _searchNow() =>
      unawaited(_ref.read(provider.notifier).search(query: _buildQuery()));

  void _scheduleSearch() {
    _debounce?.cancel();
    if (!hasQuery) {
      _typingPending = false;
      _tab = SearchResultTab.messages;
      notifyListeners();
      _searchNow();
      return;
    }
    _typingPending = true;
    notifyListeners();
    _debounce = Timer(_kTypingDebounce, () {
      if (_disposed) {
        return;
      }
      _typingPending = false;
      notifyListeners();
      runSearch();
    });
  }

  void runSearch({bool remember = false}) {
    _debounce?.cancel();
    if (_typingPending) {
      _typingPending = false;
      notifyListeners();
    }
    final MessageSearchQuery query = _buildQuery();
    _lastSearchSignature = _searchSignature;
    unawaited(_ref.read(provider.notifier).search(query: query));
    if (remember && query.hasSearchTerms) {
      unawaited(this.remember());
    }
  }

  Future<void> remember({bool refinable = true}) async {
    if (!hasQuery) {
      return;
    }
    await _history.record(
      text: _committedText,
      tokens: _tokens,
      scope: _scope,
      sort: _sort,
      refinable: refinable,
    );
  }

  void submit() {
    final SearchActiveFilter? active = _activeFilter;
    if (active != null) {
      final SearchToken? token = resolveTypedSearchFilter(active);
      if (token != null) {
        addToken(token);
      }
      focusNode.requestFocus();
      return;
    }
    if (_showsSettledResults) {
      unawaited(remember());
    } else {
      runSearch(remember: true);
    }
    focusNode.unfocus();
  }

  void addToken(SearchToken token) {
    final SearchActiveFilter? active = _activeFilter;
    if (active != null) {
      final TextEditingValue stripped = removeSearchRange(
        textController.value,
        active.start,
        active.end,
      );
      _lastText = stripped.text;
      textController.value = stripped;
    }
    _activeFilter = null;
    _tokens = addSearchToken(_tokens, token);
    notifyListeners();
    runSearch(remember: true);
  }

  void removeToken(SearchToken token) {
    _tokens = <SearchToken>[
      for (final SearchToken existing in _tokens)
        if (existing != token) existing,
    ];
    notifyListeners();
    if (hasQuery) {
      runSearch();
    } else {
      _scheduleSearch();
    }
  }

  void clearAll() {
    _debounce?.cancel();
    _history.reset();
    _lastText = '';
    textController.clear();
    _tokens = const <SearchToken>[];
    _activeFilter = null;
    _typingPending = false;
    _tab = SearchResultTab.messages;
    notifyListeners();
    _searchNow();
  }

  void startFilter(SearchTokenKind kind) {
    textController.value = insertSearchFilterPrefix(textController.value, kind);
    focusNode.requestFocus();
  }

  bool selectTab(SearchResultTab tab) {
    if (tab == _tab) {
      return false;
    }
    _tab = tab;
    notifyListeners();
    return true;
  }

  void setOptions({
    MessageSearchSortFilter? sort,
    MessageSearchScopeFilter? scope,
  }) {
    _sort = sort ?? _sort;
    _scope = scope ?? _scope;
    notifyListeners();
    if (hasQuery) {
      runSearch();
    }
  }

  void restoreRecent(SearchHistoryEntry entry) {
    final ({String text, List<SearchToken> tokens}) query = entry.query;
    _debounce?.cancel();
    _lastText = query.text;
    textController.value = TextEditingValue(
      text: query.text,
      selection: TextSelection.collapsed(offset: query.text.length),
    );
    _tokens = query.tokens;
    _activeFilter = null;
    _typingPending = false;
    _tab = SearchResultTab.messages;
    _scope = entry.scope;
    _sort = entry.sort;
    notifyListeners();
    runSearch();
    unawaited(remember(refinable: false));
    focusNode.unfocus();
  }
}
