import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/copies_status.dart';

import '../../../helpers/test_l10n.dart';

void main() {
  test('phones say phone in the heading and status', () {
    const FavoritesCopiesState phone = FavoritesCopiesState(
      available: true,
      phone: true,
    );
    expect(
      favoritesCopiesHeading(testL10n, phone),
      testL10n.favoriteItemsCopiesOnThisPhone,
    );
    expect(
      favoritesCopiesStatusText(testL10n, phone).title,
      testL10n.favoriteItemsCopiesOffTitlePhone,
    );
    expect(
      favoritesCopiesHeading(testL10n, const FavoritesCopiesState()),
      testL10n.favoriteItemsCopiesOnThisComputer,
    );
  });

  test('phone errors never ask for another folder', () {
    expect(
      favoritesCopiesErrorText(
        testL10n,
        FavoritesCopiesError.diskFull,
        phone: true,
      ),
      testL10n.favoriteItemsCopiesDiskFullPhone,
    );
    for (final FavoritesCopiesError error in <FavoritesCopiesError>[
      FavoritesCopiesError.missingFolder,
      FavoritesCopiesError.noPermission,
      FavoritesCopiesError.otherAccount,
    ]) {
      expect(
        favoritesCopiesErrorText(testL10n, error, phone: true),
        testL10n.favoriteItemsCopiesSaveFailedPhone,
      );
    }
  });
}
