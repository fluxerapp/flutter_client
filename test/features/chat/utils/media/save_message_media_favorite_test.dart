import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_state.dart';
import 'package:fluxer_app/features/chat/utils/media/save_message_media_favorite.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';

import '../../../../helpers/test_l10n.dart';
import '../../../favorites/support/favorite_fixtures.dart';

final FavoriteTarget _itemTarget = attachmentFavoriteTarget(
  attachmentId: '30',
  url: 'https://cdn.example.com/cat.png',
  proxyUrl: null,
  contentType: 'image/png',
  width: 10,
  height: 10,
  placeholder: null,
  isGifv: false,
  name: const AutoFavoriteName(
    name: 'Cat',
    nameGenerated: false,
    tagHints: <String>[],
  ),
  forwarded: false,
  channelId: '10',
  messageId: '20',
)!;

void main() {
  test('offers one Add to Favorites action', () {
    final MediaFavoriteState state = MediaFavoriteState(
      favoriteItemTarget: _itemTarget,
      favoriteItem: null,
    );
    int toggles = 0;
    final List<FluxerBottomSheetMenuItem> items = buildMediaFavoriteMenuItems(
      l10n: testL10n,
      state: state,
      onToggle: () => toggles++,
    );
    expect(items, hasLength(1));
    expect(items.single.label, testL10n.favoriteItemsAddToFavorites);
    items.single.onTap();
    expect(toggles, 1);
    expect(
      mediaFavoriteToggleLabel(testL10n, state),
      testL10n.favoriteItemsAddToFavorites,
    );
  });

  test('flips to Remove from Favorites', () {
    final MediaFavoriteState state = MediaFavoriteState(
      favoriteItemTarget: _itemTarget,
      favoriteItem: FavoriteItem(favoriteWireFixture(id: '1')),
    );
    expect(state.isFavorited, isTrue);
    final List<FluxerBottomSheetMenuItem> items = buildMediaFavoriteMenuItems(
      l10n: testL10n,
      state: state,
      onToggle: () {},
    );
    expect(items.single.label, testL10n.favoriteItemsRemoveFromFavorites);
  });

  test('hides the action without a target', () {
    const MediaFavoriteState state = MediaFavoriteState(
      favoriteItemTarget: null,
      favoriteItem: null,
    );
    expect(state.canFavorite, isFalse);
    expect(
      buildMediaFavoriteMenuItems(
        l10n: testL10n,
        state: state,
        onToggle: () {},
      ),
      isEmpty,
    );
  });
}
