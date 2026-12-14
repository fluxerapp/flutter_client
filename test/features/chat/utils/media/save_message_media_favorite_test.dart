import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_media_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_state.dart';
import 'package:fluxer_app/features/chat/utils/media/save_message_media_favorite.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';

import '../../../../helpers/test_l10n.dart';
import '../../../favorites/support/favorite_fixtures.dart';

const MessageMediaFavoriteTarget _mediaTarget = MessageMediaFavoriteTarget(
  defaultName: 'cat',
  attachmentId: '30',
);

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
  test('favorite items mode offers one Add to Favorites action', () {
    final MediaFavoriteState state = MediaFavoriteState.favoriteItems(
      target: _mediaTarget,
      favoriteItemTarget: _itemTarget,
      favoriteItem: null,
    );
    MediaFavoriteMenuAction? picked;
    final List<FluxerBottomSheetMenuItem> items = buildMediaFavoriteMenuItems(
      l10n: testL10n,
      state: state,
      onAction: (MediaFavoriteMenuAction action) => picked = action,
    );
    expect(items, hasLength(1));
    expect(items.single.label, testL10n.favoriteItemsAddToFavorites);
    items.single.onTap();
    expect(picked, MediaFavoriteMenuAction.toggleFavoriteItem);
    expect(
      mediaFavoriteToggleLabel(testL10n, state),
      testL10n.favoriteItemsAddToFavorites,
    );
  });

  test('favorite items mode flips to Remove from Favorites', () {
    final MediaFavoriteState state = MediaFavoriteState.favoriteItems(
      target: _mediaTarget,
      favoriteItemTarget: _itemTarget,
      favoriteItem: FavoriteItem(favoriteWireFixture(id: '1')),
    );
    expect(state.isToolbarFavorited, isTrue);
    final List<FluxerBottomSheetMenuItem> items = buildMediaFavoriteMenuItems(
      l10n: testL10n,
      state: state,
      onAction: (_) {},
    );
    expect(items.single.label, testL10n.favoriteItemsRemoveFromFavorites);
  });

  test('favorite items mode hides the action without a target', () {
    const MediaFavoriteState state = MediaFavoriteState.favoriteItems(
      target: _mediaTarget,
      favoriteItemTarget: null,
      favoriteItem: null,
    );
    expect(state.canFavorite, isFalse);
    expect(
      buildMediaFavoriteMenuItems(
        l10n: testL10n,
        state: state,
        onAction: (_) {},
      ),
      isEmpty,
    );
  });

  test('legacy mode keeps the saved media labels', () {
    const MediaFavoriteState state = MediaFavoriteState(
      canFavorite: true,
      isGifFavoriteMedia: false,
      hasUrlOnlyGifFavorite: false,
      hasSavedMediaFavorite: false,
      isToolbarFavorited: false,
      saveGifFavoritesAsSavedMedia: false,
      target: _mediaTarget,
    );
    expect(
      mediaFavoriteToggleLabel(testL10n, state),
      testL10n.favoritesAddToFavorites,
    );
  });
}
