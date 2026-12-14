import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/search/data/history_repository.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/providers/repositories_provider.dart';

class ChannelSearchHistoryRecorder {
  ChannelSearchHistoryRecorder(this._ref, {required this.contextKey});

  final WidgetRef _ref;
  final String contextKey;
  SearchHistoryEntry? _sessionRecent;

  void reset() => _sessionRecent = null;

  Future<void> record({
    required String text,
    required List<SearchToken> tokens,
    required MessageSearchScopeFilter scope,
    required MessageSearchSortFilter sort,
    required bool refinable,
  }) async {
    final SearchHistoryEntry entry = SearchHistoryEntry.fromQuery(
      contextKey: contextKey,
      text: text,
      tokens: tokens,
      scopeIndex: scope.index,
      sortIndex: sort.index,
      timestampMs: DateTime.now().millisecondsSinceEpoch,
    );
    final SearchHistoryEntry? previous = _sessionRecent;
    _sessionRecent = refinable ? entry : null;
    final SearchHistoryRepository repository = await _ref.read(
      searchHistoryRepositoryProvider.future,
    );
    await repository.addEntry(entry, replacing: previous);
  }
}
