import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/favorites/data/items_repository.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/upload_file.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/providers/upload_provider.dart';
import 'package:fluxer_app/features/favorites/utils/file_size.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/test_l10n.dart';
import '../support/favorite_fixtures.dart';

const int _kLimit = 1 << 20;

ProviderContainer _container(FakeFavoriteItemsRepository repository) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      currentUserIdProvider.overrideWithValue('me'),
      favoritesEnabledProvider.overrideWithValue(true),
      favoriteItemsRepositoryProvider.overrideWithValue(repository),
      instanceLimitProvider.overrideWith((Ref ref, String key) => _kLimit),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

FavoriteUploadFile _file(String name, {String contentType = 'image/png'}) =>
    FavoriteUploadFile(
      name: name,
      length: 4,
      contentType: contentType,
      open: () => Stream<List<int>>.value(<int>[1, 2, 3, 4]),
    );

String _summary(ProviderContainer container) =>
    container.read(toastProvider).last.toast.message;

Future<void> _settle(ProviderContainer container) async {
  for (int i = 0; i < 20 && container.read(favoritesUploadProvider).busy; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  await Future<void>.delayed(
    fluxerToastAnimationDuration + const Duration(milliseconds: 50),
  );
}

void main() {
  test('uploads each file, adds it to favorites and says so', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    container.read(favoritesUploadProvider.notifier).add(
      testL10n,
      <FavoriteUploadFile>[_file('cat.png'), _file('dog.png')],
    );
    await _settle(container);
    expect(repository.uploads.map((upload) => upload.filename), <String>[
      'cat.png',
      'dog.png',
    ]);
    expect(
      container.read(favoriteItemsProvider).items.map((item) => item.name),
      containsAll(<String>['cat.png', 'dog.png']),
    );
    expect(_summary(container), testL10n.favoriteItemsUploaded(2));
    expect(container.read(favoritesUploadProvider).busy, isFalse);
  });

  test('skips files that are not media and reports them', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    final ProviderContainer container = _container(repository);
    container.read(favoritesUploadProvider.notifier).add(
      testL10n,
      <FavoriteUploadFile>[_file('notes.pdf', contentType: 'application/pdf')],
    );
    await _settle(container);
    expect(repository.uploads, isEmpty);
    expect(
      _summary(container),
      testL10n.favoriteItemsUploadUnsupported('notes.pdf'),
    );
  });

  test('a file over the upload limit is not sent', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    final ProviderContainer container = _container(repository);
    container
        .read(favoritesUploadProvider.notifier)
        .add(testL10n, <FavoriteUploadFile>[
          FavoriteUploadFile(
            name: 'huge.mp4',
            length: _kLimit + 1,
            contentType: 'video/mp4',
            open: () => const Stream<List<int>>.empty(),
          ),
        ]);
    await _settle(container);
    expect(repository.uploads, isEmpty);
    expect(
      _summary(container),
      testL10n.favoriteItemsUploadTooLarge(
        'huge.mp4',
        favoriteFileSize(testL10n, _kLimit),
      ),
    );
  });

  test('a file that is already a favorite is counted separately', () async {
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(state: favoritesStateFixture())
          ..onUpload = (String filename) async => (
            item: favoriteWireFixture(id: '5', name: filename),
            created: false,
          );
    final ProviderContainer container = _container(repository);
    container.read(favoritesUploadProvider.notifier).add(
      testL10n,
      <FavoriteUploadFile>[_file('cat.png')],
    );
    await _settle(container);
    expect(_summary(container), testL10n.favoriteItemsUploadAlreadyFavorite(1));
  });

  test('cancelling stops the queue and says so', () async {
    final Completer<FavoriteUploadResult> pending =
        Completer<FavoriteUploadResult>();
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    )..onUpload = (String _) => pending.future;
    final ProviderContainer container = _container(repository);
    final FavoritesUploadNotifier notifier = container.read(
      favoritesUploadProvider.notifier,
    )..add(testL10n, <FavoriteUploadFile>[_file('a.png'), _file('b.png')]);
    await Future<void>.delayed(Duration.zero);
    notifier.cancel();
    pending.completeError(
      DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.cancel,
      ),
    );
    await _settle(container);
    expect(repository.uploads.map((upload) => upload.filename), <String>[
      'a.png',
    ]);
    expect(_summary(container), testL10n.favoriteItemsUploadCancelled);
  });

  test('uploading a missing file again restores it and says so', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    final ProviderContainer container = _container(repository);
    final FavoriteItem missing = FavoriteItem(
      favoriteWireFixture(id: '7', name: 'Gone', status: 'unavailable'),
    );
    final FavoriteRestoreOutcome outcome = await container
        .read(favoritesUploadProvider.notifier)
        .restoreFrom(testL10n, missing, _file('gone.gif'));
    await _settle(container);
    expect(outcome, FavoriteRestoreOutcome.restored);
    expect(repository.restored.single, (
      id: '7',
      filename: 'gone.gif',
      length: 4,
    ));
    expect(_summary(container), testL10n.favoriteItemsRestoredToast('Gone'));
  });

  test('uploading a missing file again over the limit is not sent', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    final ProviderContainer container = _container(repository);
    final FavoriteItem missing = FavoriteItem(
      favoriteWireFixture(id: '7', name: 'Gone', status: 'unavailable'),
    );
    final FavoriteRestoreOutcome outcome = await container
        .read(favoritesUploadProvider.notifier)
        .restoreFrom(
          testL10n,
          missing,
          FavoriteUploadFile(
            name: 'gone.mp4',
            length: _kLimit + 1,
            contentType: 'video/mp4',
            open: () => const Stream<List<int>>.empty(),
          ),
        );
    await _settle(container);
    expect(outcome, FavoriteRestoreOutcome.tooLarge);
    expect(repository.restored, isEmpty);
    expect(
      _summary(container),
      testL10n.favoriteItemsRestoreTooLarge(
        'Gone',
        favoriteFileSize(testL10n, _kLimit),
      ),
    );
  });

  test('a file that cannot be read is not sent and says so', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    final ProviderContainer container = _container(repository);
    final FavoriteItem missing = FavoriteItem(
      favoriteWireFixture(id: '7', name: 'Gone', status: 'unavailable'),
    );
    final FavoriteRestoreOutcome outcome = await container
        .read(favoritesUploadProvider.notifier)
        .restoreFrom(
          testL10n,
          missing,
          FavoriteUploadFile(
            name: 'gone.gif',
            length: 4,
            contentType: 'image/gif',
            open: () => Stream<List<int>>.error(const FileSystemException()),
          ),
        );
    await _settle(container);
    expect(outcome, FavoriteRestoreOutcome.failed);
    expect(repository.restored, isEmpty);
    expect(_summary(container), testL10n.favoriteItemsRestoreFailed('Gone'));
  });

  test('removing an uploaded favorite offers no undo', () async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(),
    );
    final ProviderContainer container = _container(repository);
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    container.read(favoritesUploadProvider.notifier).add(
      testL10n,
      <FavoriteUploadFile>[_file('cat.png')],
    );
    await _settle(container);
    final FavoriteItem uploaded = container
        .read(favoriteItemsProvider)
        .items
        .single;
    await container
        .read(favoriteItemsProvider.notifier)
        .unfavorite(testL10n, uploaded);
    await Future<void>.delayed(
      fluxerToastAnimationDuration + const Duration(milliseconds: 50),
    );
    final ToastEntry removed = container.read(toastProvider).last;
    expect(removed.toast.message, testL10n.favoriteItemsRemovedToast);
    expect(removed.toast.action, isNull);
  });
}
