import 'dart:convert';

import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int kSearchHistoryLimit = 10;
const int kSearchHistoryDisplayLimit = 5;
const String _kHistoryPrefsKey = 'channel_search_history_v1';

class SearchHistoryRepository {
  SearchHistoryRepository(this._prefs);

  final SharedPreferences _prefs;

  List<SearchHistoryEntry> readForContext(String rawContextKey) {
    final String contextKey = normalizeSearchContextKey(rawContextKey);
    return _readAll()
        .where(
          (SearchHistoryEntry e) => e.contextKey == contextKey && !e.isEmpty,
        )
        .toList();
  }

  Future<void> addEntry(
    SearchHistoryEntry entry, {
    SearchHistoryEntry? replacing,
  }) async {
    if (entry.isEmpty) {
      return;
    }
    final Set<String> signatures = <String>{
      entry.signature,
      if (replacing != null && entry.refines(replacing)) replacing.signature,
    };
    final List<SearchHistoryEntry> all = _readAll()
      ..removeWhere(
        (SearchHistoryEntry e) =>
            e.contextKey == normalizeSearchContextKey(entry.contextKey) &&
            signatures.contains(e.signature),
      )
      ..insert(0, entry);
    await _write(_capPerContext(all));
  }

  Future<void> removeEntry(SearchHistoryEntry entry) async {
    final String signature = entry.signature;
    final List<SearchHistoryEntry> all = _readAll()
      ..removeWhere(
        (SearchHistoryEntry e) =>
            e.contextKey == normalizeSearchContextKey(entry.contextKey) &&
            e.signature == signature,
      );
    await _write(all);
  }

  Future<void> clearForContext(String rawContextKey) async {
    final String contextKey = normalizeSearchContextKey(rawContextKey);
    final List<SearchHistoryEntry> all = _readAll()
      ..removeWhere((SearchHistoryEntry e) => e.contextKey == contextKey);
    await _write(all);
  }

  Future<void> _write(List<SearchHistoryEntry> entries) {
    return _prefs.setString(
      _kHistoryPrefsKey,
      jsonEncode(entries.map((SearchHistoryEntry e) => e.toJson()).toList()),
    );
  }

  List<SearchHistoryEntry> _capPerContext(List<SearchHistoryEntry> entries) {
    final Map<String, Set<String>> seen = <String, Set<String>>{};
    return <SearchHistoryEntry>[
      for (final SearchHistoryEntry entry in entries)
        if (_keep(
          seen.putIfAbsent(
            normalizeSearchContextKey(entry.contextKey),
            () => <String>{},
          ),
          entry,
        ))
          entry,
    ];
  }

  bool _keep(Set<String> signatures, SearchHistoryEntry entry) {
    if (signatures.length >= kSearchHistoryLimit) {
      return false;
    }
    return signatures.add(entry.signature);
  }

  List<SearchHistoryEntry> _readAll() {
    final String? raw = _prefs.getString(_kHistoryPrefsKey);
    if (raw == null || raw.isEmpty) {
      return <SearchHistoryEntry>[];
    }
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return _capPerContext(
        decoded
            .map(
              (dynamic e) =>
                  SearchHistoryEntry.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );
    } on Object {
      return <SearchHistoryEntry>[];
    }
  }
}
