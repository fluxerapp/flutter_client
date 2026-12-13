import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/test_l10n.dart';
import '../support/favorite_fixtures.dart';

FavoriteTarget _target(String url) => attachmentFavoriteTarget(
  attachmentId: '30',
  url: url,
  proxyUrl: url,
  contentType: 'image/png',
  width: 10,
  height: 10,
  placeholder: null,
  isGifv: false,
  name: const AutoFavoriteName(
    name: 'Dog',
    nameGenerated: false,
    tagHints: <String>[],
  ),
  forwarded: false,
  channelId: '10',
  messageId: '20',
)!;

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

FluxerToast? _visibleToast(ProviderContainer container) {
  final List<ToastEntry> entries = container
      .read(toastProvider)
      .where((ToastEntry entry) => entry.isVisible)
      .toList();
  return entries.isEmpty ? null : entries.last.toast;
}

void main() {
  test('ensureLoaded fetches the state and boot items', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(version: '7'),
      bootItems: <FavoriteItemWire>[
        favoriteWireFixture(id: '1', favoritedAt: '2026-12-01T00:00:00Z'),
        favoriteWireFixture(id: '2', favoritedAt: '2026-12-02T00:00:00Z'),
      ],
    );
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    final FavoritesCollection collection = container.read(
      favoriteItemsProvider,
    );
    expect(collection.status, FavoritesLoadStatus.loaded);
    expect(collection.heldVersion, '7');
    expect(collection.items.map((FavoriteItem item) => item.id), <String>[
      '2',
      '1',
    ]);
  });

  test(
    'a cached collection with the same version skips the boot fetch',
    () async {
      final FakeFavoriteItemsRepository repository =
          FakeFavoriteItemsRepository(
              state: favoritesStateFixture(version: '7'),
            )
            ..cache = (
              version: '7',
              items: <FavoriteItemWire>[favoriteWireFixture(id: '9')],
            );
      final ProviderContainer container = _container(repository);
      await container.read(favoriteItemsProvider.notifier).ensureLoaded();
      expect(repository.bootCalls, 0);
      expect(container.read(favoriteItemsProvider).get('9'), isNotNull);
    },
  );

  test(
    'favorite inserts an optimistic item that settles to the server item',
    () async {
      final FakeFavoriteItemsRepository repository =
          FakeFavoriteItemsRepository(
              state: favoritesStateFixture(),
              bootItems: <FavoriteItemWire>[favoriteWireFixture(id: '1')],
            )
            ..onFavorite = (FavoriteTarget target, String nonce) =>
                favoriteWireFixture(id: '500', url: target.url);
      final ProviderContainer container = _container(repository);
      final FavoriteItemsNotifier notifier = container.read(
        favoriteItemsProvider.notifier,
      );
      await notifier.ensureLoaded();
      final Future<FavoriteItem?> pending = notifier.favorite(
        testL10n,
        _target('https://cdn.example.com/dog.png'),
      );
      final FavoritesCollection during = container.read(favoriteItemsProvider);
      expect(
        during.items.where((FavoriteItem item) => item.optimistic),
        hasLength(1),
      );
      expect(
        during.findByKeys(_target('https://cdn.example.com/dog.png').keys),
        isNotNull,
      );
      final FavoriteItem? settled = await pending;
      expect(settled?.id, '500');
      final FavoritesCollection after = container.read(favoriteItemsProvider);
      expect(
        after.items.where((FavoriteItem item) => item.optimistic),
        isEmpty,
      );
      expect(after.get('500')?.renderKey, repository.favorited.single.nonce);
      expect(
        _visibleToast(container)?.message,
        testL10n.favoriteItemsAddedToast,
      );
    },
  );

  test('a gateway create with our nonce settles the optimistic item', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
      bootItems: <FavoriteItemWire>[favoriteWireFixture(id: '1')],
    );
    final ProviderContainer container = _container(repository);
    final FavoriteItemsNotifier notifier = container.read(
      favoriteItemsProvider.notifier,
    );
    await notifier.ensureLoaded();
    late String nonce;
    repository.onFavorite = (FavoriteTarget target, String sent) {
      nonce = sent;
      notifier.handleItemCreate(favoriteWireFixture(id: '600'), '11', sent);
      return favoriteWireFixture(id: '600');
    };
    await notifier.favorite(testL10n, _target('https://cdn.example.com/x.png'));
    final FavoritesCollection collection = container.read(
      favoriteItemsProvider,
    );
    expect(nonce, isNotEmpty);
    expect(
      collection.items.map((FavoriteItem item) => item.id),
      containsAll(<String>['1', '600']),
    );
    expect(collection.items, hasLength(2));
    expect(collection.heldVersion, '11');
  });

  test(
    'a failed favorite removes the optimistic item and shows an error',
    () async {
      final FakeFavoriteItemsRepository repository =
          FakeFavoriteItemsRepository(
            state: favoritesStateFixture(),
            bootItems: <FavoriteItemWire>[favoriteWireFixture(id: '1')],
          )..failFavorite = Exception('offline');
      final ProviderContainer container = _container(repository);
      final FavoriteItemsNotifier notifier = container.read(
        favoriteItemsProvider.notifier,
      );
      await notifier.ensureLoaded();
      await notifier.favorite(
        testL10n,
        _target('https://cdn.example.com/y.png'),
      );
      expect(container.read(favoriteItemsProvider).items, hasLength(1));
      await Future<void>.delayed(
        fluxerToastAnimationDuration + const Duration(milliseconds: 20),
      );
      expect(
        _visibleToast(container)?.message,
        testL10n.favoriteItemsCouldNotAdd,
      );
    },
  );

  test('unfavorite removes the item and undo puts it back', () async {
    final FavoriteItemWire wire = favoriteWireFixture(id: '1');
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(
            state: favoritesStateFixture(),
            bootItems: <FavoriteItemWire>[wire],
          )
          ..onFavorite = (FavoriteTarget target, String nonce) =>
              favoriteWireWith(wire, id: '2');
    final ProviderContainer container = _container(repository);
    final FavoriteItemsNotifier notifier = container.read(
      favoriteItemsProvider.notifier,
    );
    await notifier.ensureLoaded();
    await notifier.unfavorite(
      testL10n,
      container.read(favoriteItemsProvider).get('1')!,
    );
    expect(repository.unfavorited, <String>['1']);
    expect(container.read(favoriteItemsProvider).items, isEmpty);
    final FluxerToast toast = _visibleToast(container)!;
    expect(toast.message, testL10n.favoriteItemsRemovedToast);
    toast.action!.onPressed();
    await pumpEventQueue();
    expect(container.read(favoriteItemsProvider).get('2')?.name, 'Cat');
  });

  test('a failed unfavorite restores the item', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
      bootItems: <FavoriteItemWire>[favoriteWireFixture(id: '1')],
    )..failUnfavorite = Exception('offline');
    final ProviderContainer container = _container(repository);
    final FavoriteItemsNotifier notifier = container.read(
      favoriteItemsProvider.notifier,
    );
    await notifier.ensureLoaded();
    await notifier.unfavorite(
      testL10n,
      container.read(favoriteItemsProvider).get('1')!,
    );
    expect(container.read(favoriteItemsProvider).get('1'), isNotNull);
    expect(
      _visibleToast(container)?.message,
      testL10n.favoriteItemsCouldNotRemove,
    );
  });

  test('edit applies the change at once and keeps the server answer', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
      bootItems: <FavoriteItemWire>[favoriteWireFixture(id: '1')],
    );
    final ProviderContainer container = _container(repository);
    final FavoriteItemsNotifier notifier = container.read(
      favoriteItemsProvider.notifier,
    );
    await notifier.ensureLoaded();
    final bool saved = await notifier.edit(
      testL10n,
      container.read(favoriteItemsProvider).get('1')!,
      const FavoriteEdit(name: 'Renamed', tags: <String>['a', 'b']),
    );
    expect(saved, isTrue);
    final FavoriteItem item = container.read(favoriteItemsProvider).get('1')!;
    expect(item.name, 'Renamed');
    expect(item.tags, <String>['a', 'b']);
    expect(repository.edits.single.name, 'Renamed');
  });

  test(
    'deletes during a boot load are not undone by the loaded page',
    () async {
      final FakeFavoriteItemsRepository repository =
          FakeFavoriteItemsRepository(
            state: favoritesStateFixture(version: '3'),
            bootItems: <FavoriteItemWire>[
              favoriteWireFixture(id: '1'),
              favoriteWireFixture(id: '2'),
            ],
          );
      final ProviderContainer container = _container(repository);
      final FavoriteItemsNotifier notifier = container.read(
        favoriteItemsProvider.notifier,
      );
      final Future<void> loading = notifier.ensureLoaded();
      await Future<void>.delayed(Duration.zero);
      notifier.handleItemDelete(<String>['2'], '4');
      await loading;
      final FavoritesCollection collection = container.read(
        favoriteItemsProvider,
      );
      expect(collection.get('2'), isNull);
      expect(collection.removedIds, contains('2'));
    },
  );

  test('state updates with resync reload the collection', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(version: '1'),
      bootItems: <FavoriteItemWire>[favoriteWireFixture(id: '1')],
    );
    final ProviderContainer container = _container(repository);
    final FavoriteItemsNotifier notifier = container.read(
      favoriteItemsProvider.notifier,
    );
    await notifier.ensureLoaded();
    repository.bootItems = <FavoriteItemWire>[favoriteWireFixture(id: '5')];
    notifier.handleStateUpdate(
      favoritesStateFixture(version: '2'),
      resync: true,
    );
    await pumpEventQueue();
    final FavoritesCollection collection = container.read(
      favoriteItemsProvider,
    );
    expect(collection.heldVersion, '2');
    expect(collection.items.single.id, '5');
    expect(collection.mode, sdk.FavoritesMode.local);
  });

  test('undo after removing several puts them all back at once', () async {
    final List<FavoriteItemWire> wires = <FavoriteItemWire>[
      favoriteWireFixture(id: '1'),
      favoriteWireFixture(id: '2'),
      favoriteWireFixture(id: '3'),
    ];
    int created = 100;
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(
            state: favoritesStateFixture(),
            bootItems: wires,
          )
          ..onFavorite = (FavoriteTarget target, String nonce) =>
              favoriteWireFixture(id: '${created++}', url: target.url);
    final ProviderContainer container = _container(repository);
    final FavoriteItemsNotifier notifier = container.read(
      favoriteItemsProvider.notifier,
    );
    await notifier.ensureLoaded();
    await notifier.unfavoriteMany(
      testL10n,
      container.read(favoriteItemsProvider).items,
    );
    expect(container.read(favoriteItemsProvider).items, isEmpty);
    _visibleToast(container)!.action!.onPressed();
    expect(
      container
          .read(favoriteItemsProvider)
          .items
          .where((FavoriteItem item) => item.optimistic),
      hasLength(3),
    );
    await pumpEventQueue();
    final FavoritesCollection collection = container.read(
      favoriteItemsProvider,
    );
    expect(collection.items, hasLength(3));
    expect(
      collection.items.where((FavoriteItem item) => item.optimistic),
      isEmpty,
    );
  });

  test(
    'a cache read during a boot load keeps deletes from that load',
    () async {
      final FakeFavoriteItemsRepository repository =
          FakeFavoriteItemsRepository(
              state: favoritesStateFixture(version: '5'),
              bootItems: <FavoriteItemWire>[
                favoriteWireFixture(id: '1'),
                favoriteWireFixture(id: '2'),
              ],
            )
            ..bootGate = Completer<void>()
            ..cache = (
              version: '4',
              items: <FavoriteItemWire>[
                favoriteWireFixture(id: '1'),
                favoriteWireFixture(id: '2'),
              ],
            );
      final ProviderContainer container = _container(repository);
      final FavoriteItemsNotifier notifier = container.read(
        favoriteItemsProvider.notifier,
      );
      final Future<void> loading = notifier.ensureLoaded();
      await pumpEventQueue();
      notifier.handleItemDelete(<String>['2'], '6');
      await notifier.hydrateFromCache();
      expect(container.read(favoriteItemsProvider).get('2'), isNull);
      repository.bootGate!.complete();
      await loading;
      expect(container.read(favoriteItemsProvider).get('2'), isNull);
      expect(container.read(favoriteItemsProvider).get('1'), isNotNull);
    },
  );

  test('cache writes after the first only send what changed', () {
    fakeAsync((FakeAsync async) {
      final FakeFavoriteItemsRepository repository =
          FakeFavoriteItemsRepository(
            state: favoritesStateFixture(version: '7'),
            bootItems: <FavoriteItemWire>[
              favoriteWireFixture(id: '1'),
              favoriteWireFixture(id: '2'),
            ],
          );
      final ProviderContainer container = _container(repository);
      final FavoriteItemsNotifier notifier = container.read(
        favoriteItemsProvider.notifier,
      );
      unawaited(notifier.ensureLoaded());
      async
        ..flushMicrotasks()
        ..elapse(const Duration(seconds: 2));
      expect(repository.cacheWrites.single.previous, isNull);
      notifier.handleItemDelete(<String>['1'], '8');
      async.elapse(const Duration(seconds: 2));
      expect(repository.cacheWrites, hasLength(2));
      expect(
        repository.cacheWrites.last.previous,
        same(repository.cacheWrites.first.items),
      );
      expect(repository.cacheWrites.last.items.keys, <String>['2']);
      expect(repository.cache?.version, '8');
    });
  });
}
