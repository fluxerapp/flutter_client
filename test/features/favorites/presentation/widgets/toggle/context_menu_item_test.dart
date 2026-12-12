import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/toggle/context_menu_item.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../support/favorite_fixtures.dart';

const String _kLinkUrl = 'https://example.com/article';

final FavoriteTarget _target = embedFavoriteTarget(
  channelId: '10',
  messageId: '20',
  kind: sdk.FavoriteKind.link,
  kindHint: FavoriteKindHint.link,
  url: _kLinkUrl,
  name: const AutoFavoriteName(
    name: 'Article',
    nameGenerated: false,
    tagHints: <String>[],
  ),
  isGifv: false,
)!;

Future<FakeFavoriteItemsRepository> _pump(
  WidgetTester tester, {
  required List<FavoriteItemWire> items,
  required VoidCallback onClose,
}) async {
  final FakeFavoriteItemsRepository repository =
      FakeFavoriteItemsRepository(
          state: favoritesStateFixture(total: items.length),
          bootItems: items,
        )
        ..onFavorite = (FavoriteTarget target, String nonce) =>
            favoriteWireFromJson(
              favoriteWireJsonFixture(id: '900', url: target.url),
            );
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        favoritesEnabledProvider.overrideWithValue(true),
        favoriteItemsRepositoryProvider.overrideWithValue(repository),
      ],
      child: Material(
        child: FavoriteToggleContextMenuItem(target: _target, onClose: onClose),
      ),
    ),
  );
  final ProviderContainer container = ProviderScope.containerOf(
    tester.element(find.byType(FavoriteToggleContextMenuItem)),
  );
  await container.read(favoriteItemsProvider.notifier).ensureLoaded();
  await tester.pump();
  return repository;
}

Future<void> _drain(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 10));
}

void main() {
  testWidgets('shows Add to Favorites and favorites the target', (
    WidgetTester tester,
  ) async {
    int closed = 0;
    final FakeFavoriteItemsRepository repository = await _pump(
      tester,
      items: const <FavoriteItemWire>[],
      onClose: () => closed++,
    );
    expect(find.text(testL10n.favoriteItemsAddToFavorites), findsOneWidget);
    await tester.tap(find.text(testL10n.favoriteItemsAddToFavorites));
    await tester.pump();
    expect(closed, 1);
    expect(repository.favorited.single.target.kindHint, FavoriteKindHint.link);
    expect(
      find.text(testL10n.favoriteItemsRemoveFromFavorites),
      findsOneWidget,
    );
    await _drain(tester);
  });

  testWidgets('shows Remove from Favorites for a favorited target', (
    WidgetTester tester,
  ) async {
    final FakeFavoriteItemsRepository repository = await _pump(
      tester,
      items: <FavoriteItemWire>[
        favoriteWireFromJson(
          favoriteWireJsonFixture(id: '700', kind: 'link', url: _kLinkUrl),
        ),
      ],
      onClose: () {},
    );
    expect(
      find.text(testL10n.favoriteItemsRemoveFromFavorites),
      findsOneWidget,
    );
    await tester.tap(find.text(testL10n.favoriteItemsRemoveFromFavorites));
    await tester.pump();
    expect(repository.unfavorited, <String>['700']);
    expect(find.text(testL10n.favoriteItemsAddToFavorites), findsOneWidget);
    await _drain(tester);
  });
}
