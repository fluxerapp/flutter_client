import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/gif_picker_content.dart';
import 'package:fluxer_app/features/chat/providers/pickers/gif_provider.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/selection.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../../favorites/support/favorite_fixtures.dart';
import '../../../../favorites/support/picker_harness.dart';

const Duration _kCategoryPressHold = Duration(milliseconds: 60);
const sdk.Locale _kLocale = sdk.Locale.enUs;

FavoriteItemWire _gifWire(String id, String name, String favoritedAt) =>
    favoriteWireFromJson(
      favoriteWireJsonFixture(
        id: id,
        kind: 'gif',
        name: name,
        favoritedAt: favoritedAt,
        url: 'https://static.klipy.com/$id.mp4',
        source: <String, Object?>{
          'type': 'provider',
          'provider': 'klipy',
          'slug': 'slug-$id',
          'url': 'https://klipy.com/gifs/slug-$id',
        },
      ),
    );

List<Override> _overrides(FakeFavoriteItemsRepository repository) => <Override>[
  favoriteItemsRepositoryProvider.overrideWithValue(repository),
  activeGifProviderProvider.overrideWith((Ref ref) => GifProviderKind.klipy),
  gifFeaturedProvider(_kLocale).overrideWith(
    (Ref ref) => const GifPickerFeatured(
      gifs: <GifPickerGif>[],
      categories: <GifPickerCategory>[],
    ),
  ),
];

Future<void> _openFavorites(
  WidgetTester tester,
  FakeFavoriteItemsRepository repository, {
  ValueChanged<FavoriteItemSelection>? onSelect,
}) async {
  stubFavoritesImageCache();
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: _overrides(repository),
      child: Scaffold(
        body: GifPickerContent(onClose: () {}, onFavoriteItemSelect: onSelect),
      ),
    ),
  );
  final ProviderContainer container = ProviderScope.containerOf(
    tester.element(find.byType(GifPickerContent)),
  );
  await container.read(favoriteItemsProvider.notifier).ensureLoaded();
  await tester.pump();
  await tester.tap(find.text(testL10n.gifPickerFavorites));
  await tester.pump(_kCategoryPressHold);
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  testWidgets('the Favorites category lists gif favorites newest first', (
    WidgetTester tester,
  ) async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(total: 3),
      bootItems: <FavoriteItemWire>[
        _gifWire('1', 'Older wave', '2026-12-01T00:00:00Z'),
        favoriteWireFixture(id: '2', favoritedAt: '2026-12-02T00:00:00Z'),
        _gifWire('3', 'Newer dance', '2026-12-03T00:00:00Z'),
      ],
    );
    final List<FavoriteItemSelection> selections = <FavoriteItemSelection>[];
    await _openFavorites(tester, repository, onSelect: selections.add);

    final Finder newer = find.bySemanticsLabel(
      testL10n.pickerA11yFavoritedItem('Newer dance'),
    );
    final Finder older = find.bySemanticsLabel(
      testL10n.pickerA11yFavoritedItem('Older wave'),
    );
    expect(newer, findsOneWidget);
    expect(older, findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('Cat')), findsNothing);
    expect(
      tester.getTopLeft(newer).dx <= tester.getTopLeft(older).dx ||
          tester.getTopLeft(newer).dy < tester.getTopLeft(older).dy,
      isTrue,
    );
    expect(find.text(testL10n.gifPickerFavoritesEmptyTitle), findsNothing);
    await tester.tap(newer);
    await tester.pump();
    expect(selections.single.item.id, '3');
  });

  testWidgets('the Favorites category shows its empty state without gifs', (
    WidgetTester tester,
  ) async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(total: 1),
      bootItems: <FavoriteItemWire>[favoriteWireFixture(id: '2')],
    );
    await _openFavorites(tester, repository);
    expect(find.text(testL10n.gifPickerFavoritesEmptyTitle), findsOneWidget);
  });

  testWidgets('Klipy GIFs only is a menu choice that filters the view', (
    WidgetTester tester,
  ) async {
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(total: 1),
      bootItems: <FavoriteItemWire>[
        favoriteWireFromJson(
          favoriteWireJsonFixture(
            id: '5',
            kind: 'gif',
            name: 'Own wave',
            url: 'https://cdn.example.com/wave.gif',
          ),
        ),
      ],
    );
    await _openFavorites(tester, repository);
    final String name = GifProviderKind.klipy.displayName;
    expect(
      find.bySemanticsLabel(testL10n.pickerA11yFavoritedItem('Own wave')),
      findsOneWidget,
    );

    await tester.tap(
      find.bySemanticsLabel(testL10n.gifPickerFavoriteGifOptions),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(testL10n.favoriteItemsOpenFavorites), findsNothing);
    await tester.tap(find.text(testL10n.gifPickerProviderGifsOnly(name)));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tapAt(Offset.zero);
    await tester.pump(const Duration(milliseconds: 300));

    expect(
      ProviderScope.containerOf(
        tester.element(find.byType(GifPickerContent)),
      ).read(deviceFlagProvider(LocalSettingKeys.favoritesGifsProviderOnly)),
      isTrue,
    );
    expect(
      find.text(testL10n.gifPickerFavoriteProviderGifs(name)),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.gifPickerNoFavoriteProviderGifs(name)),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.gifPickerTurnOffProviderGifsOnly(name)),
      findsOneWidget,
    );
  });
}
