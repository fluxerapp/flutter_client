import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';
import 'package:fluxer_app/features/chat/data/favorite_media_repository.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:riverpod/riverpod.dart' as rp;

enum FavoriteMemeMediaFilter { all, images, videos, audio, gifs }

final favoriteMemesProvider = rp.StreamProvider<List<FavoriteMeme>>((ref) {
  final db = ref.watch(fluxerDatabaseProvider);
  final MatureAccess access = ref.watch(
    sensitiveContentProvider.select((SensitiveContentState s) => s.access),
  );
  return db.favoriteMemesDao.watchAll().map(
    (rows) => sortFavoriteMemesByNewest(
      visibleFavoriteMemes(rows.map(FavoriteMeme.fromRow), access: access),
    ),
  );
});

List<FavoriteMeme> visibleFavoriteMemes(
  Iterable<FavoriteMeme> memes, {
  required MatureAccess access,
}) => memes
    .where((FavoriteMeme meme) => !meme.nsfw || access == MatureAccess.allowed)
    .toList(growable: false);

final Provider<FavoriteMediaRepository> favoriteMediaRepositoryProvider =
    Provider<FavoriteMediaRepository>((ref) {
      return FavoriteMediaRepository(
        db: ref.watch(fluxerDatabaseProvider),
        client: ref.watch(fluxerClientProvider),
      );
    });

final favoriteMemeUsageRanksProvider = rp.FutureProvider<Map<String, int>>((
  ref,
) async {
  final Map<String, UsageEntry> usage = await ref.watch(
    expressionUsageProvider(ExpressionUsageKind.meme).future,
  );
  return rankUsageMap(
    usage,
    refreshUsageRankingHourly(ref),
    UsageRankFormula.general,
    normalizePlainUsageKey,
  ).rankByIdentity;
});

List<FavoriteMeme> filterFavoriteMemes(
  Iterable<FavoriteMeme> memes, {
  required String query,
  required FavoriteMemeMediaFilter filter,
}) {
  final normalized = query.trim().toLowerCase();
  return memes
      .where((meme) {
        if (!_matchesFilter(meme, filter)) {
          return false;
        }
        if (normalized.isEmpty) {
          return true;
        }
        return meme.name.toLowerCase().contains(normalized) ||
            (meme.altText?.toLowerCase().contains(normalized) ?? false) ||
            meme.filename.toLowerCase().contains(normalized) ||
            meme.tags.any((tag) => tag.toLowerCase().contains(normalized));
      })
      .toList(growable: false);
}

List<FavoriteMeme> sortFavoriteMemesByUsageRank(
  Iterable<FavoriteMeme> memes,
  Map<String, int> usageRanks,
) {
  final List<FavoriteMeme> sorted = [...memes];
  mergeSort(
    sorted,
    compare: (FavoriteMeme a, FavoriteMeme b) =>
        (usageRanks[b.id] ?? 0).compareTo(usageRanks[a.id] ?? 0),
  );
  return sorted;
}

List<FavoriteMeme> sortFavoriteMemesByNewest(Iterable<FavoriteMeme> memes) =>
    [...memes]..sort(_compareFavoriteMemeByNewestFirst);

bool _matchesFilter(FavoriteMeme meme, FavoriteMemeMediaFilter filter) =>
    switch (filter) {
      FavoriteMemeMediaFilter.all => true,
      FavoriteMemeMediaFilter.images =>
        meme.mediaType == FavoriteMemeMediaType.image,
      FavoriteMemeMediaFilter.videos =>
        meme.mediaType == FavoriteMemeMediaType.video,
      FavoriteMemeMediaFilter.audio =>
        meme.mediaType == FavoriteMemeMediaType.audio,
      FavoriteMemeMediaFilter.gifs =>
        meme.mediaType == FavoriteMemeMediaType.gif,
    };

int _compareFavoriteMemeByNewestFirst(FavoriteMeme a, FavoriteMeme b) =>
    _compareSnowflakeStrings(b.id, a.id);

int _compareSnowflakeStrings(String a, String b) {
  if (a == b) {
    return 0;
  }
  if (a.length != b.length) {
    return a.length.compareTo(b.length);
  }
  return a.compareTo(b);
}
