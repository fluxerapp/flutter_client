import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';

import '../support/favorite_fixtures.dart';

void main() {
  final FavoriteItem missing = FavoriteItem(
    favoriteWireFixture(id: 'm1', status: 'unavailable'),
  );

  test('a missing favorite with a kept copy can be restored', () {
    const FavoritesCopiesState copies = FavoritesCopiesState(
      available: true,
      localIds: <String>{'m1'},
    );
    expect(copies.canRestore(missing), isTrue);
    expect(copies.canUploadAgain(missing), isFalse);
  });

  test('a failed restore offers Upload again instead', () {
    const FavoritesCopiesState copies = FavoritesCopiesState(
      available: true,
      localIds: <String>{'m1'},
      restoreFailedIds: <String>{'m1'},
    );
    expect(copies.canRestore(missing), isFalse);
    expect(copies.canUploadAgain(missing), isTrue);
    expect(copies.missingWithCopy(<FavoriteItem>[missing]), isEmpty);
  });

  test('a missing favorite without a copy offers Upload again', () {
    const FavoritesCopiesState copies = FavoritesCopiesState(available: true);
    expect(copies.canRestore(missing), isFalse);
    expect(copies.canUploadAgain(missing), isTrue);
  });

  test('only restored and unchanged mean the file is back', () {
    expect(
      FavoriteRestoreOutcome.values.where(
        (FavoriteRestoreOutcome outcome) => outcome.hasFileAgain,
      ),
      <FavoriteRestoreOutcome>[
        FavoriteRestoreOutcome.restored,
        FavoriteRestoreOutcome.unchanged,
      ],
    );
  });
}
