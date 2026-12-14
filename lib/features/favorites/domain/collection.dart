import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_dart/export.dart' as sdk;

enum FavoritesLoadStatus { idle, loading, loaded }

class _FavoritesIndex {
  _FavoritesIndex(this.byId);

  final Map<String, FavoriteItem> byId;

  late final List<FavoriteItem> items = byId.values.toList()
    ..sort(compareFavoritedDesc);

  late final Map<String, FavoriteItem> keys = () {
    final Map<String, FavoriteItem> index = <String, FavoriteItem>{};
    for (final FavoriteItem item in byId.values) {
      for (final String key in item.keys) {
        index.putIfAbsent(key, () => item);
      }
    }
    return index;
  }();

  late final Map<sdk.FavoriteKind, int> kindCounts = () {
    final Map<sdk.FavoriteKind, int> counts = <sdk.FavoriteKind, int>{};
    for (final FavoriteItem item in byId.values) {
      counts[item.kind] = (counts[item.kind] ?? 0) + 1;
    }
    return counts;
  }();

  late final List<sdk.FavoriteKind> presentKinds = <sdk.FavoriteKind>[
    for (final sdk.FavoriteKind kind in kFavoriteKindOrder)
      if ((kindCounts[kind] ?? 0) > 0) kind,
  ];

  late final bool hasUsed = byId.values.any(
    (FavoriteItem item) => item.lastUsedAt != null,
  );

  late final String? oldestHeldId = () {
    String? oldest;
    for (final FavoriteItem item in byId.values) {
      if (item.optimistic) {
        continue;
      }
      if (oldest == null || compareSnowflakeIds(item.id, oldest) < 0) {
        oldest = item.id;
      }
    }
    return oldest;
  }();
}

class FavoritesCollection {
  FavoritesCollection({
    sdk.FavoritesStateResponse? state,
    FavoritesLoadStatus status = FavoritesLoadStatus.idle,
    bool loadFailed = false,
    String? heldVersion,
    Map<String, FavoriteItem> byId = const <String, FavoriteItem>{},
    Set<String> removedIds = const <String>{},
  }) : this._(
         state: state,
         status: status,
         loadFailed: loadFailed,
         heldVersion: heldVersion,
         index: _FavoritesIndex(byId),
         removedIds: removedIds,
       );

  FavoritesCollection._({
    required this.state,
    required this.status,
    required this.loadFailed,
    required this.heldVersion,
    required this._index,
    required this.removedIds,
  });

  final sdk.FavoritesStateResponse? state;
  final FavoritesLoadStatus status;
  final bool loadFailed;
  final String? heldVersion;
  final Set<String> removedIds;
  final _FavoritesIndex _index;

  Map<String, FavoriteItem> get byId => _index.byId;

  List<FavoriteItem> get items => _index.items;

  Map<sdk.FavoriteKind, int> get kindCounts => _index.kindCounts;

  List<sdk.FavoriteKind> get presentKinds => _index.presentKinds;

  bool get hasUsed => _index.hasUsed;

  String? get oldestHeldId => _index.oldestHeldId;

  sdk.FavoritesMode get mode => state?.mode ?? sdk.FavoritesMode.local;

  bool get isComplete => mode != sdk.FavoritesMode.server;

  bool get isLoaded => status == FavoritesLoadStatus.loaded;

  int get total {
    if (isComplete) {
      return byId.length;
    }
    final int stateTotal = state?.total ?? 0;
    return stateTotal > byId.length ? stateTotal : byId.length;
  }

  FavoriteItem? get(String itemId) => byId[itemId];

  FavoriteItem? findByKeys(Iterable<String> keys) {
    final Map<String, FavoriteItem> index = _index.keys;
    for (final String key in keys) {
      final FavoriteItem? item = index[key];
      if (item != null) {
        return item;
      }
    }
    return null;
  }

  Map<String, FavoriteItemWire> confirmedWiresById() =>
      <String, FavoriteItemWire>{
        for (final FavoriteItem item in byId.values)
          if (!item.optimistic) item.id: item.wire,
      };

  List<FavoriteItemWire> confirmedWires() => <FavoriteItemWire>[
    for (final FavoriteItem item in items)
      if (!item.optimistic) item.wire,
  ];

  FavoritesCollection copyWith({
    sdk.FavoritesStateResponse? Function()? state,
    FavoritesLoadStatus? status,
    bool? loadFailed,
    String? heldVersion,
    Map<String, FavoriteItem>? byId,
    Set<String>? removedIds,
  }) => FavoritesCollection._(
    state: state == null ? this.state : state(),
    status: status ?? this.status,
    loadFailed: loadFailed ?? this.loadFailed,
    heldVersion: heldVersion ?? this.heldVersion,
    index: byId == null ? _index : _FavoritesIndex(byId),
    removedIds: removedIds ?? this.removedIds,
  );
}
