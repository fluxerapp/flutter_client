import 'dart:async';

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/favorites/data/items_repository.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' as sdk;

class FavoritesRemoteResults extends ChangeNotifier {
  FavoritesRemoteResults(this._repository);

  static const Duration _kSearchDebounce = Duration(milliseconds: 120);
  static const int _kMinQueryLength = 2;
  static const int _kSearchLimit = 25;

  final FavoriteItemsRepository Function() _repository;

  List<FavoriteItem> _items = const <FavoriteItem>[];
  bool _partial = false;
  int _scanned = 0;
  bool _pending = false;
  bool _exhausted = true;
  bool _failed = false;
  String? _cursor;
  bool _loading = false;
  int _generation = 0;
  Timer? _timer;
  ({bool searching, bool paging, String query, sdk.FavoriteKind? kind})? _key;
  bool _disposed = false;

  List<FavoriteItem> get items => _items;
  bool get partial => _partial;
  int get scanned => _scanned;
  bool get pending => _pending;
  bool get exhausted => _exhausted;
  bool get failed => _failed;

  void update({
    required bool enabled,
    required String query,
    required sdk.FavoriteKind? kind,
    required String? oldestHeldId,
  }) {
    final String trimmed = query.trim();
    final bool searching = enabled && trimmed.length >= _kMinQueryLength;
    final bool paging = enabled && trimmed.isEmpty;
    final ({bool searching, bool paging, String query, sdk.FavoriteKind? kind})
    key = (searching: searching, paging: paging, query: trimmed, kind: kind);
    if (key == _key) {
      return;
    }
    _key = key;
    _generation++;
    _timer?.cancel();
    _loading = false;
    _failed = false;
    _items = const <FavoriteItem>[];
    _partial = false;
    _scanned = 0;
    if (paging) {
      _pending = false;
      _cursor = oldestHeldId;
      _exhausted = false;
      _notify();
      return;
    }
    _cursor = null;
    _exhausted = true;
    _pending = searching;
    _notify();
    if (!searching) {
      return;
    }
    final int generation = _generation;
    _timer = Timer(_kSearchDebounce, () => unawaited(_search(generation)));
  }

  Future<void> _search(int generation) async {
    final ({bool searching, bool paging, String query, sdk.FavoriteKind? kind})?
    key = _key;
    if (key == null) {
      return;
    }
    try {
      final FavoritesSearchPage page = await _repository().search(
        key.query,
        kind: key.kind,
        limit: _kSearchLimit,
      );
      if (_disposed || generation != _generation) {
        return;
      }
      _items = <FavoriteItem>[
        for (final wire in page.items) FavoriteItem(wire),
      ];
      _partial = page.partial;
      _scanned = page.scanned;
      _pending = false;
      _notify();
    } on Object catch (error, stackTrace) {
      talker.warning('[Favorites] Search failed', error, stackTrace);
      if (_disposed || generation != _generation) {
        return;
      }
      _pending = false;
      _notify();
    }
  }

  void loadMore() {
    final ({bool searching, bool paging, String query, sdk.FavoriteKind? kind})?
    key = _key;
    if (key == null || !key.paging || _loading || _exhausted) {
      return;
    }
    _loading = true;
    if (_failed) {
      _failed = false;
      _notify();
    }
    final int generation = _generation;
    unawaited(_loadPage(generation, key.kind, _cursor));
  }

  Future<void> _loadPage(
    int generation,
    sdk.FavoriteKind? kind,
    String? cursor,
  ) async {
    try {
      final FavoriteItemsPage page = await _repository().fetchPage(
        kind: kind,
        cursor: cursor,
      );
      if (_disposed || generation != _generation) {
        return;
      }
      _items = <FavoriteItem>[
        ..._items,
        for (final wire in page.items) FavoriteItem(wire),
      ];
      _cursor = page.nextCursor;
      _exhausted = page.nextCursor == null;
      _notify();
    } on Object catch (error, stackTrace) {
      talker.warning('[Favorites] Paging failed', error, stackTrace);
      if (!_disposed && generation == _generation) {
        _failed = true;
        _notify();
      }
    } finally {
      if (!_disposed && generation == _generation) {
        _loading = false;
      }
    }
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
