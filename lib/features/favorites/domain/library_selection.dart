import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';

class FavoritesLibrarySelection extends ChangeNotifier {
  bool _selecting = false;
  final Set<String> _ids = <String>{};
  String? _anchor;
  List<FavoriteItem> _visible = const <FavoriteItem>[];
  List<FavoriteItem> _known = const <FavoriteItem>[];

  bool get selecting => _selecting;

  Set<String> get ids => UnmodifiableSetView<String>(_ids);

  int get count => _ids.length;

  bool contains(String id) => _ids.contains(id);

  List<FavoriteItem> get selectedItems => <FavoriteItem>[
    for (final FavoriteItem item in _known)
      if (_ids.contains(item.id)) item,
  ];

  int get _visibleChecked => _ids.isEmpty
      ? 0
      : _visible.where((FavoriteItem item) => _ids.contains(item.id)).length;

  bool get allChecked =>
      _visible.isNotEmpty && _visibleChecked == _visible.length;

  bool get someChecked {
    final int checked = _visibleChecked;
    return checked > 0 && checked < _visible.length;
  }

  void start([FavoriteItem? first]) {
    _selecting = true;
    if (first != null) {
      _ids
        ..clear()
        ..add(first.id);
      _anchor = first.id;
    }
    notifyListeners();
  }

  void stop() {
    if (!_selecting && _ids.isEmpty) {
      return;
    }
    _selecting = false;
    _ids.clear();
    _anchor = null;
    notifyListeners();
  }

  void toggle(FavoriteItem item, {bool shift = false}) {
    final int from = shift && _anchor != null
        ? _visible.indexWhere((FavoriteItem entry) => entry.id == _anchor)
        : -1;
    final int to = from == -1
        ? -1
        : _visible.indexWhere((FavoriteItem entry) => entry.id == item.id);
    if (from != -1 && to != -1) {
      final int start = from < to ? from : to;
      final int end = from < to ? to : from;
      for (int index = start; index <= end; index++) {
        _ids.add(_visible[index].id);
      }
    } else {
      if (!_ids.remove(item.id)) {
        _ids.add(item.id);
      }
      _anchor = item.id;
    }
    notifyListeners();
  }

  void selectAllVisible() {
    _ids
      ..clear()
      ..addAll(_visible.map((FavoriteItem item) => item.id));
    notifyListeners();
  }

  void toggleAll() {
    if (allChecked) {
      _ids.clear();
      notifyListeners();
    } else {
      selectAllVisible();
    }
  }

  void replace(Iterable<String> ids) {
    final List<String> next = ids.toList();
    _ids
      ..clear()
      ..addAll(next);
    notifyListeners();
  }

  bool sync({
    required List<FavoriteItem> visible,
    required List<FavoriteItem> known,
  }) {
    _visible = visible;
    _known = known;
    if (_ids.isEmpty) {
      return false;
    }
    final Set<String> knownIds = <String>{
      for (final FavoriteItem item in known) item.id,
    };
    final int before = _ids.length;
    _ids.retainWhere(knownIds.contains);
    return _ids.length != before;
  }

  void notifySynced() => notifyListeners();
}
