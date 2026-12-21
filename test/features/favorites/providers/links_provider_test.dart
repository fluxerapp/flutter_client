import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/links_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/test_l10n.dart';
import '../support/favorite_fixtures.dart';

ProviderContainer _container(FakeFavoriteItemsRepository repository) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      currentUserIdProvider.overrideWithValue('me'),
      favoriteItemsRepositoryProvider.overrideWithValue(repository),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Future<void> _settle(ProviderContainer container) async {
  for (int i = 0; i < 20 && container.read(favoriteLinksProvider).busy; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  await Future<void>.delayed(
    fluxerToastAnimationDuration + const Duration(milliseconds: 50),
  );
}

DioException _apiError(String code) => DioException(
  requestOptions: RequestOptions(path: '/users/@me/favorites'),
  response: Response<Map<String, dynamic>>(
    requestOptions: RequestOptions(path: '/users/@me/favorites'),
    statusCode: 400,
    data: <String, dynamic>{'code': code, 'message': code},
  ),
);

void main() {
  test('adds each link one after another and sums them up', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    int added = 0;
    repository.onAddLink = (String url) => (
      wire: favoriteWireFixture(id: 'link-${added++}', url: url),
      created: !url.endsWith('old.gif'),
    );
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    List<FavoriteLinkFailure>? failures;
    container.read(favoriteLinksProvider.notifier).add(testL10n, <String>[
      'https://a.example/new.gif',
      'https://a.example/old.gif',
      'https://a.example/more.gif',
    ], onFailed: (List<FavoriteLinkFailure> value) => failures = value);
    await _settle(container);

    expect(repository.addedLinks, hasLength(3));
    expect(container.read(favoriteItemsProvider).items, hasLength(3));
    expect(failures, isNull);
    expect(
      container.read(toastProvider).last.toast.message,
      testL10n.favoriteItemsSentenceJoin(
        testL10n.favoriteItemsLinksAdded(2),
        testL10n.favoriteItemsLinksAlreadyFavorite(1),
      ),
    );
    expect(container.read(favoriteLinksProvider).busy, isFalse);
  });

  test('hands back the links that failed with their reasons', () async {
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(state: favoritesStateFixture())
          ..onAddLink = (String url) => switch (url) {
            'https://a.example/blocked.gif' => throw _apiError(
              'CONTENT_BLOCKED',
            ),
            'https://a.example/broken.gif' => throw _apiError(
              'MEDIA_METADATA_ERROR',
            ),
            _ => (wire: favoriteWireFixture(id: 'ok', url: url), created: true),
          };
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    List<FavoriteLinkFailure> failures = const <FavoriteLinkFailure>[];
    container.read(favoriteLinksProvider.notifier).add(testL10n, <String>[
      'https://a.example/blocked.gif',
      'https://a.example/fine.gif',
      'https://a.example/broken.gif',
    ], onFailed: (List<FavoriteLinkFailure> value) => failures = value);
    await _settle(container);

    expect(failures.map((FavoriteLinkFailure failure) => failure.url), <String>[
      'https://a.example/blocked.gif',
      'https://a.example/broken.gif',
    ]);
    expect(
      failures.map((FavoriteLinkFailure failure) => failure.reason),
      <FavoriteLinkOutcome>[
        FavoriteLinkOutcome.blocked,
        FavoriteLinkOutcome.unsupported,
      ],
    );
    expect(
      container.read(toastProvider).last.toast.message,
      testL10n.favoriteItemsLinksAdded(1),
    );
  });

  test('links added after Cancel start a new batch', () async {
    int added = 0;
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(state: favoritesStateFixture())
          ..addLinkGate = Completer<void>()
          ..onAddLink = (String url) => (
            wire: favoriteWireFixture(id: 'link-${added++}', url: url),
            created: true,
          );
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    final FavoriteLinksNotifier links =
        container.read(favoriteLinksProvider.notifier)..add(testL10n, <String>[
          'https://a.example/one.gif',
          'https://a.example/two.gif',
        ], onFailed: (_) {});
    await Future<void>.delayed(Duration.zero);
    links.cancel();
    expect(container.read(favoriteLinksProvider).busy, isFalse);
    links.add(testL10n, <String>[
      'https://a.example/three.gif',
    ], onFailed: (_) {});
    repository.addLinkGate!.complete();
    await _settle(container);

    expect(repository.addedLinks, <String>[
      'https://a.example/one.gif',
      'https://a.example/three.gif',
    ]);
    expect(
      container
          .read(favoriteItemsProvider)
          .items
          .map((FavoriteItem item) => item.url),
      contains('https://a.example/three.gif'),
    );
    expect(container.read(favoriteLinksProvider).busy, isFalse);
  });
}
