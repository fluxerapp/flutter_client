import 'dart:async';
import 'dart:typed_data';

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/favorites/data/items_repository.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/favorites/services/archive.dart';
import 'package:fluxer_app/features/favorites/utils/files.dart';
import 'package:fluxer_app/features/favorites/utils/request_retry.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const Map<String, String> _kFallbackContentTypes = <String, String>{
  'gif': 'image/gif',
  'video': 'video/mp4',
  'audio': 'audio/mpeg',
};

class FavoritesImportResult {
  int added = 0;
  int alreadyHere = 0;
  int failed = 0;
  int restored = 0;
  bool cancelled = false;
}

String? favoritePreviewContentType(FavoritesManifestItem item) {
  final String? contentType = item.contentType?.toLowerCase();
  final String? fallback = _kFallbackContentTypes[item.kind];
  if (contentType == null || fallback == null) {
    return contentType ?? fallback;
  }
  if (item.kind == 'gif') {
    return contentType == 'image/gif' || contentType.startsWith('video/')
        ? contentType
        : fallback;
  }
  return contentType.startsWith('${item.kind}/') ? contentType : fallback;
}

List<String> favoriteManifestKeys(FavoritesManifestItem item) => favoriteKeys(
  provider: item.source.provider,
  slug: item.source.slug,
  urls: <String?>[item.source.url, item.url],
);

Map<String, Object?> favoriteImportBody(
  FavoritesManifestItem item,
  DateTime now,
) {
  final String url = item.source.url ?? item.url;
  final Map<String, Object?>? provider = favoriteProviderSourceJson(
    item.source.provider,
    item.source.slug,
  );
  final DateTime? favoritedAt = DateTime.tryParse(item.favoritedAt);
  return <String, Object?>{
    'source': provider == null
        ? <String, Object?>{'type': 'url', 'url': url}
        : <String, Object?>{...provider, 'url': url},
    if (item.name.isNotEmpty) 'name': item.name,
    if (item.altText != null && item.altText!.isNotEmpty)
      'alt_text': item.altText,
    'tags': item.tags,
    if (item.kind == 'sticker' || item.kind == 'link') 'kind': item.kind,
    if (favoritedAt != null && favoritedAt.isBefore(now))
      'favorited_at': item.favoritedAt,
    'preview': <String, Object?>{
      'width': item.width,
      'height': item.height,
      'content_type': favoritePreviewContentType(item),
    },
  };
}

class FavoritesImporter {
  FavoritesImporter({
    required this.items,
    required this.collection,
    required this.repository,
    required this.l10n,
    required this.maxUploadBytes,
    required this.token,
    this.onStep,
    this.waitOnline,
    this.pollInterval = const Duration(milliseconds: 1500),
    this.pollCount = 4,
    this.retries = 6,
    this.retryDelay = const Duration(seconds: 1),
  });

  final FavoriteItemsNotifier items;
  final FavoritesCollection Function() collection;
  final FavoriteItemsRepository repository;
  final FluxerLocalizations l10n;
  final int maxUploadBytes;
  final FavoritesTransferToken token;
  final void Function()? onStep;
  final Future<void> Function()? waitOnline;
  final Duration pollInterval;
  final int pollCount;
  final int retries;
  final Duration retryDelay;

  Future<void> _wait(Duration duration) => Future.any(<Future<void>>[
    Future<void>.delayed(duration),
    token.whenCancelled,
  ]);

  Future<void> _online() async {
    final Future<void> Function()? wait = waitOnline;
    if (wait == null || token.cancelled) {
      return;
    }
    await Future.any(<Future<void>>[wait(), token.whenCancelled]);
  }

  Future<({FavoriteItemWire wire, bool created})> _create(
    Map<String, Object?> body,
  ) async {
    for (int attempt = 0; ; attempt++) {
      try {
        return await repository.importItem(body);
      } on Object catch (error) {
        if (attempt >= retries ||
            !isRetryableRequestError(error) ||
            token.cancelled) {
          rethrow;
        }
        await _online();
        await _wait(retryBackoff(retryDelay, attempt));
        token.check();
      }
    }
  }

  Future<FavoriteItemWire> _settled(FavoriteItemWire initial) async {
    FavoriteItemWire current = initial;
    for (
      int poll = 0;
      poll < pollCount &&
          current.status == sdk.FavoriteItemStatus.resolving &&
          !token.cancelled;
      poll++
    ) {
      await _wait(pollInterval);
      current = collection().get(initial.id)?.wire ?? current;
    }
    return current;
  }

  Future<FavoritesImportResult> run(FavoritesParsedArchive parsed) async {
    final FavoritesImportResult result = FavoritesImportResult()
      ..failed = parsed.skipped;
    final FavoritesCollection held = collection();
    final Set<String> knownHashes = <String>{
      for (final FavoriteItem item in held.items)
        if (item.contentHash != null && item.contentHash!.isNotEmpty)
          item.contentHash!,
    };
    final Set<String> seenKeys = <String>{};
    final List<({FavoritesManifestItem item, Uint8List? data})> pending =
        <({FavoritesManifestItem item, Uint8List? data})>[];
    for (final FavoritesManifestItem item in parsed.items) {
      final Uint8List? data = item.file == null
          ? null
          : parsed.files[item.file];
      final String? hash = data == null
          ? item.sha256
          : parsed.hashes[item.file] ?? sha256Hex(data);
      final List<String> keys = favoriteManifestKeys(item);
      final bool duplicate =
          (hash != null && knownHashes.contains(hash)) ||
          keys.any(seenKeys.contains) ||
          collection().findByKeys(keys) != null;
      seenKeys.addAll(keys);
      token.check();
      if (duplicate) {
        result.alreadyHere++;
        onStep?.call();
        continue;
      }
      pending.add((item: item, data: data));
    }
    pending.sort(
      (
        ({FavoritesManifestItem item, Uint8List? data}) a,
        ({FavoritesManifestItem item, Uint8List? data}) b,
      ) => a.item.favoritedAt.compareTo(b.item.favoritedAt),
    );
    final List<
      ({FavoriteItemWire wire, FavoritesManifestItem item, Uint8List data})
    >
    created =
        <
          ({FavoriteItemWire wire, FavoritesManifestItem item, Uint8List data})
        >[];
    try {
      for (final ({FavoritesManifestItem item, Uint8List? data}) entry
          in pending) {
        await _online();
        if (token.cancelled) {
          break;
        }
        try {
          final ({FavoriteItemWire wire, bool created}) response =
              await _create(favoriteImportBody(entry.item, DateTime.now()));
          if (token.cancelled) {
            break;
          }
          if (!response.created) {
            result.alreadyHere++;
          } else {
            result.added++;
            items.handleItemsUpdate(<FavoriteItemWire>[response.wire], null);
            final Uint8List? data = entry.data;
            if (data != null && entry.item.kind != 'link') {
              created.add((wire: response.wire, item: entry.item, data: data));
            }
          }
        } on FavoritesTransferCancelled {
          break;
        } on Object catch (error) {
          talker.warning('[Favorites] Failed to import a favorite: $error');
          result.failed++;
        }
        onStep?.call();
      }
      if (created.isNotEmpty && !token.cancelled) {
        await _wait(pollInterval);
      }
      for (final ({
            FavoriteItemWire wire,
            FavoritesManifestItem item,
            Uint8List data,
          })
          entry
          in created) {
        if (token.cancelled) {
          break;
        }
        final FavoriteItemWire settled = await _settled(entry.wire);
        final FavoriteItem? current = collection().get(settled.id);
        if (settled.status != sdk.FavoriteItemStatus.unavailable ||
            current == null) {
          continue;
        }
        await _online();
        if (token.cancelled) {
          break;
        }
        final String? file = entry.item.file;
        final FavoriteRestoreOutcome outcome = await items.restoreFile(
          l10n,
          current,
          data: entry.data,
          filename: file == null ? entry.item.name : file.split('/').last,
          contentType: entry.item.contentType ?? '',
          maxBytes: maxUploadBytes,
          quiet: true,
        );
        if (outcome == FavoriteRestoreOutcome.restored) {
          result.restored++;
        }
      }
    } finally {
      result.cancelled = token.cancelled;
    }
    return result;
  }
}
