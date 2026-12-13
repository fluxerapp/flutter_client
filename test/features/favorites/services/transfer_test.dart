import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/favorites/services/archive.dart';
import 'package:fluxer_app/features/favorites/services/file_fetch.dart';
import 'package:fluxer_app/features/favorites/services/transfer.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/test_l10n.dart';
import '../support/favorite_fixtures.dart';

class _Fetcher extends FavoritesFileFetcher {
  @override
  Future<bool> downloadTo(FavoriteItemWire wire, String target) async {
    await File(target).writeAsString(wire.id);
    return true;
  }
}

class _NoCopies extends FavoritesCopiesNotifier {
  @override
  FavoritesCopiesState build() => const FavoritesCopiesState();
}

ProviderContainer _container(FakeFavoriteItemsRepository repository) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      currentUserIdProvider.overrideWithValue('me'),
      favoritesEnabledProvider.overrideWithValue(true),
      favoriteItemsRepositoryProvider.overrideWithValue(repository),
      favoritesFileFetcherProvider.overrideWithValue(_Fetcher()),
      favoritesCopiesProvider.overrideWith(_NoCopies.new),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

String? _toast(ProviderContainer container) {
  final List<ToastEntry> visible = container
      .read(toastProvider)
      .where((ToastEntry entry) => entry.isVisible)
      .toList();
  return visible.isEmpty ? null : visible.last.toast.message;
}

void main() {
  test('exports every favorite into one archive', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
      bootItems: <FavoriteItemWire>[
        favoriteWireFixture(id: '1'),
        favoriteWireFixture(id: '2'),
      ],
    );
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    Uint8List? saved;
    await exportFavoritesWith(
      container,
      testL10n,
      progressToast: false,
      save: (String name, String path) async {
        saved = File(path).readAsBytesSync();
        return true;
      },
    );

    final FavoritesParsedArchive parsed = readFavoritesArchive(saved!, 10);
    expect(
      parsed.items.map((FavoritesManifestItem i) => i.id).toSet(),
      <String>{'1', '2'},
    );
    expect(parsed.files.length, 2);
    expect(_toast(container), testL10n.favoriteItemsExported(2));
    expect(container.read(favoritesTransferProvider).busy, isFalse);
  });

  test('refuses a second transfer while one runs', () async {
    final ProviderContainer container = _container(
      FakeFavoriteItemsRepository(state: favoritesStateFixture()),
    );
    final FavoritesTransferToken? token = container
        .read(favoritesTransferProvider.notifier)
        .start(FavoritesTransferKind.import);
    await exportFavoritesWith(container, testL10n, progressToast: false);
    expect(_toast(container), testL10n.favoriteItemsTransferBusy);
    container.read(favoritesTransferProvider.notifier).finish(token!);
  });

  test('imports an archive and reports what happened', () async {
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(state: favoritesStateFixture())
          ..onImport = (Map<String, Object?> body) =>
              (wire: favoriteWireFixture(id: '9'), created: true);
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    final List<int> manifest = utf8.encode(
      jsonEncode(
        favoritesManifestJson(
          items: <FavoritesManifestItem>[
            const FavoritesManifestItem(
              id: '1',
              kind: 'image',
              name: 'Cat',
              tags: <String>[],
              url: 'https://cdn.example.com/cat.png',
              source: FavoritesManifestSource(),
              favoritedAt: '2026-01-01T00:00:00.000Z',
            ),
          ],
          exportedAt: '2026-01-01T00:00:00.000Z',
        ),
      ),
    );
    final Archive archive = Archive()
      ..addFile(
        ArchiveFile.noCompress(
          kFavoritesManifestName,
          manifest.length,
          manifest,
        ),
      );
    await importFavoritesWith(
      container,
      testL10n,
      read: () async => ZipEncoder().encodeBytes(archive),
      progressToast: false,
      pollInterval: Duration.zero,
    );

    expect(repository.imported.single['name'], 'Cat');
    expect(_toast(container), testL10n.favoriteItemsImported(1));
  });

  test('reports an unreadable file', () async {
    final ProviderContainer container = _container(
      FakeFavoriteItemsRepository(state: favoritesStateFixture()),
    );
    await importFavoritesWith(
      container,
      testL10n,
      read: () async => Uint8List.fromList(<int>[0x50, 0x4b, 1, 2, 3]),
      progressToast: false,
    );
    expect(_toast(container), testL10n.favoriteItemsImportUnreadable);
  });
}
