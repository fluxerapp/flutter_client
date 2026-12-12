import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:riverpod/misc.dart';

final ProviderFamily<FavoriteItem?, String> _favoriteItemForKeysProvider =
    Provider.autoDispose.family<FavoriteItem?, String>((Ref ref, String keys) {
      final List<String> list = keys.isEmpty
          ? const <String>[]
          : keys.split('\n');
      return ref.watch(
        favoriteItemsProvider.select(
          (FavoritesCollection collection) => collection.findByKeys(list),
        ),
      );
    });

FavoriteItem? watchFavoriteItem(WidgetRef ref, FavoriteTarget? target) {
  if (target == null) {
    return null;
  }
  return ref.watch(_favoriteItemForKeysProvider(target.keys.join('\n')));
}

void toggleFavoriteTarget(
  WidgetRef ref,
  FluxerLocalizations l10n,
  FavoriteTarget target,
) {
  final FavoriteItemsNotifier notifier = ref.read(
    favoriteItemsProvider.notifier,
  );
  final FavoriteItem? current = ref
      .read(favoriteItemsProvider)
      .findByKeys(target.keys);
  if (current != null) {
    unawaited(notifier.unfavorite(l10n, current));
  } else {
    unawaited(notifier.favorite(l10n, target));
  }
}
