import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/favorites/services/archive.dart';
import 'package:fluxer_app/features/favorites/services/importer.dart';
import 'package:fluxer_app/features/favorites/services/transfer.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/test_l10n.dart';
import '../support/favorite_fixtures.dart';

FavoritesManifestItem _item(
  String id, {
  String url = 'https://cdn.example.com/x.png',
  String? file,
  String favoritedAt = '2026-01-01T00:00:00.000Z',
  List<String> tags = const <String>[],
}) => FavoritesManifestItem(
  id: id,
  kind: 'image',
  name: 'Item $id',
  tags: tags,
  url: url,
  file: file,
  source: FavoritesManifestSource(url: url),
  favoritedAt: favoritedAt,
);

ProviderContainer _container(FakeFavoriteItemsRepository repository) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      currentUserIdProvider.overrideWithValue('me'),
      favoritesEnabledProvider.overrideWithValue(true),
      favoriteItemsRepositoryProvider.overrideWithValue(repository),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

FavoritesImporter _importer(ProviderContainer container) => FavoritesImporter(
  items: container.read(favoriteItemsProvider.notifier),
  collection: () => container.read(favoriteItemsProvider),
  repository: container.read(favoriteItemsRepositoryProvider),
  l10n: testL10n,
  maxUploadBytes: 1 << 20,
  token: FavoritesTransferToken(),
  pollInterval: Duration.zero,
);

void main() {
  test('skips items already favorited and repeated in the archive', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
      bootItems: <FavoriteItemWire>[
        favoriteWireFixture(id: '10', url: 'https://cdn.example.com/old.png'),
      ],
    );
    int created = 0;
    repository.onImport = (Map<String, Object?> body) =>
        (wire: favoriteWireFixture(id: '${200 + created++}'), created: true);
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();

    final FavoritesImportResult result = await _importer(container).run(
      FavoritesParsedArchive(
        items: <FavoritesManifestItem>[
          _item('1', url: 'https://cdn.example.com/old.png'),
          _item(
            '2',
            url: 'https://cdn.example.com/new.png',
            favoritedAt: '2026-02-01T00:00:00.000Z',
            tags: <String>['fresh'],
          ),
          _item('3', url: 'https://cdn.example.com/new.png'),
          _item(
            '4',
            url: 'https://cdn.example.com/other.png',
            favoritedAt: '2025-01-01T00:00:00.000Z',
          ),
        ],
        files: const <String, Uint8List>{},
        skipped: 1,
      ),
    );

    expect(result.added, 2);
    expect(result.alreadyHere, 2);
    expect(result.failed, 1);
    expect(result.cancelled, isFalse);
    expect(repository.imported, hasLength(2));
    expect(
      (repository.imported.first['source']! as Map<String, Object?>)['url'],
      'https://cdn.example.com/other.png',
    );
    expect(repository.imported.last['tags'], <String>['fresh']);
    expect(
      repository.imported.last['favorited_at'],
      '2026-02-01T00:00:00.000Z',
    );
    expect(container.read(favoriteItemsProvider).get('200'), isNotNull);
  });

  test('restores the file of an imported item that is unavailable', () async {
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(state: favoritesStateFixture())
          ..onImport = (Map<String, Object?> body) => (
            wire: favoriteWireFixture(id: '300', status: 'unavailable'),
            created: true,
          );
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();

    final FavoritesImportResult result = await _importer(container).run(
      FavoritesParsedArchive(
        items: <FavoritesManifestItem>[
          _item('1', file: 'files/images/Item 1.png'),
        ],
        files: <String, Uint8List>{
          'files/images/Item 1.png': Uint8List.fromList(utf8.encode('png')),
        },
        skipped: 0,
      ),
    );

    expect(result.added, 1);
    expect(result.restored, 1);
    expect(repository.restored.single.id, '300');
    expect(repository.restored.single.filename, 'Item 1.png');
  });

  test('a server answer of an existing item counts as already here', () async {
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(state: favoritesStateFixture())
          ..onImport = (Map<String, Object?> body) =>
              (wire: favoriteWireFixture(id: '400'), created: false);
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();

    final FavoritesImportResult result = await _importer(container).run(
      FavoritesParsedArchive(
        items: <FavoritesManifestItem>[_item('1')],
        files: const <String, Uint8List>{},
        skipped: 0,
      ),
    );

    expect(result.added, 0);
    expect(result.alreadyHere, 1);
  });

  group('favoritesImportSummary', () {
    test('describes simple, mixed and cancelled imports', () {
      expect(
        favoritesImportSummary(testL10n, FavoritesImportResult()..added = 3),
        testL10n.favoriteItemsImported(3),
      );
      expect(
        favoritesImportSummary(
          testL10n,
          FavoritesImportResult()
            ..added = 2
            ..alreadyHere = 1,
        ),
        testL10n.favoriteItemsSentenceJoin(
          testL10n.favoriteItemsImportedSentence(2),
          testL10n.favoriteItemsAlreadyHereSentence(1),
        ),
      );
      expect(
        favoritesImportSummary(
          testL10n,
          FavoritesImportResult()..alreadyHere = 4,
        ),
        testL10n.favoriteItemsNothingNew(4),
      );
      expect(
        favoritesImportSummary(
          testL10n,
          FavoritesImportResult()..cancelled = true,
        ),
        testL10n.favoriteItemsImportCancelled,
      );
      expect(
        favoritesImportSummary(testL10n, FavoritesImportResult()..restored = 2),
        testL10n.favoriteItemsRestoredFiles(2),
      );
    });
  });
}
