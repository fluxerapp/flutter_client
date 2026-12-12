import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_dart/export.dart' as sdk;

enum FavoriteSort { added, used, name, size }

const List<sdk.FavoriteKind> kFavoriteKindOrder = <sdk.FavoriteKind>[
  sdk.FavoriteKind.image,
  sdk.FavoriteKind.gif,
  sdk.FavoriteKind.video,
  sdk.FavoriteKind.sticker,
  sdk.FavoriteKind.link,
  sdk.FavoriteKind.audio,
];

int compareFavoritedDesc(FavoriteItem a, FavoriteItem b) {
  final int byTime = b.favoritedAt.compareTo(a.favoritedAt);
  return byTime != 0 ? byTime : compareSnowflakeIds(b.id, a.id);
}

int _compareNames(String a, String b) {
  final int folded = a.toLowerCase().compareTo(b.toLowerCase());
  return folded != 0 ? folded : a.compareTo(b);
}

List<FavoriteItem> sortFavoriteItems(
  Iterable<FavoriteItem> items,
  FavoriteSort sort,
) {
  final List<FavoriteItem> sorted = <FavoriteItem>[...items];
  switch (sort) {
    case FavoriteSort.added:
      sorted.sort(compareFavoritedDesc);
    case FavoriteSort.used:
      sorted.sort((FavoriteItem a, FavoriteItem b) {
        final int byUse = (b.lastUsedAt ?? 0).compareTo(a.lastUsedAt ?? 0);
        return byUse != 0 ? byUse : compareFavoritedDesc(a, b);
      });
    case FavoriteSort.name:
      sorted.sort((FavoriteItem a, FavoriteItem b) {
        final int byName = _compareNames(a.name, b.name);
        return byName != 0 ? byName : compareFavoritedDesc(a, b);
      });
    case FavoriteSort.size:
      sorted.sort((FavoriteItem a, FavoriteItem b) {
        final int bySize = b.size.compareTo(a.size);
        return bySize != 0 ? bySize : compareFavoritedDesc(a, b);
      });
  }
  return sorted;
}

int _queryScore(FavoriteItem item, String needle) {
  final String name = item.name.toLowerCase();
  if (name == needle) {
    return 4;
  }
  if (name.startsWith(needle)) {
    return 3;
  }
  final int index = item.haystack.indexOf(needle);
  if (index == -1) {
    return 0;
  }
  final String before = index == 0 ? '\n' : item.haystack[index - 1];
  return before == ' ' || before == '\n' || before == '-' || before == '_'
      ? 2
      : 1;
}

List<FavoriteItem> filterFavoriteItems(
  Iterable<FavoriteItem> items, {
  required sdk.FavoriteKind? kind,
  required String query,
}) {
  final String needle = query.trim().toLowerCase();
  final Iterable<FavoriteItem> pool = kind == null
      ? items
      : items.where((FavoriteItem item) => item.kind == kind);
  if (needle.isEmpty) {
    return pool.toList(growable: false);
  }
  final List<({FavoriteItem item, int score})> scored =
      <({FavoriteItem item, int score})>[];
  for (final FavoriteItem item in pool) {
    final int score = _queryScore(item, needle);
    if (score > 0) {
      scored.add((item: item, score: score));
    }
  }
  scored.sort((a, b) {
    final int byScore = b.score.compareTo(a.score);
    return byScore != 0 ? byScore : b.item.rankAt.compareTo(a.item.rankAt);
  });
  return <FavoriteItem>[
    for (final ({FavoriteItem item, int score}) entry in scored) entry.item,
  ];
}

List<FavoriteItem> mergeFavoritesResults(
  List<FavoriteItem> local,
  List<FavoriteItem> remote, {
  required Set<String> removedIds,
}) {
  if (remote.isEmpty) {
    return local;
  }
  final Set<String> seen = <String>{
    for (final FavoriteItem item in local) item.id,
    ...removedIds,
  };
  return <FavoriteItem>[
    ...local,
    for (final FavoriteItem item in remote)
      if (seen.add(item.id)) item,
  ];
}
