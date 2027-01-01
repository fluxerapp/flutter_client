import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/page.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_value_row.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:riverpod/src/framework.dart' show Override;
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../support/favorite_fixtures.dart';
import '../../../support/picker_harness.dart';

class _FixedCopies extends FavoritesCopiesNotifier {
  _FixedCopies(this.fixed);

  final FavoritesCopiesState fixed;

  @override
  FavoritesCopiesState build() => fixed;
}

List<FavoriteItemWire> _items() => <FavoriteItemWire>[
  favoritePickerWire('1', 'image', 'Cat'),
  favoritePickerWire('2', 'gif', 'Dog'),
  favoritePickerWire('3', 'video', 'Sunset'),
];

Future<FakeFavoriteItemsRepository> _pump(
  WidgetTester tester, {
  required bool touch,
  FavoritesCopiesState copies = const FavoritesCopiesState(),
}) async {
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  stubFavoritesImageCache();
  final Size size = touch ? const Size(390, 1600) : const Size(900, 1600);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final List<FavoriteItemWire> items = _items();
  final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
    state: favoritesStateFixture(total: items.length),
    bootItems: items,
  );
  const Widget page = Material(child: FavoritesSettingsPage());
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        favoriteItemsRepositoryProvider.overrideWithValue(repository),
        favoritesCopiesProvider.overrideWith(() => _FixedCopies(copies)),
        inputModalityOverride(touch: touch),
      ],
      child: MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: true),
        child: touch ? page : const DesktopPointerUiScope(child: page),
      ),
    ),
  );
  for (int i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  return repository;
}

void main() {
  testWidgets('desktop shows every section with copies available', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      touch: false,
      copies: const FavoritesCopiesState(
        available: true,
        config: FavoritesCopiesConfig(enabled: true),
        defaultFolder: '/tmp/Favorites/1',
        phase: FavoritesCopiesPhase.upToDate,
      ),
    );

    expect(find.text(testL10n.messagesMediaDisplayGroupTitle), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsShowInSuggestions), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsShowButton), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsKeepCopies), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsChooseFolder), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsCopiesPause), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsTransferTitle), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsExport), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsImport), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsYourFavorites), findsOneWidget);
    expect(find.text('Cat'), findsOneWidget);
    expect(
      find.text(testL10n.favoriteItemsCopiesUpToDateTitle),
      findsOneWidget,
    );
  });

  testWidgets('phones keep copies with phone wording and no folder controls', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      touch: true,
      copies: const FavoritesCopiesState(
        available: true,
        phone: true,
        canUseFolders: false,
        config: FavoritesCopiesConfig(enabled: true),
        defaultFolder: '/var/mobile/Documents/Favorites/1',
        phase: FavoritesCopiesPhase.upToDate,
      ),
    );

    expect(find.text(testL10n.favoriteItemsCopiesOnThisPhone), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsKeepCopiesPhone), findsOneWidget);
    expect(
      find.text(testL10n.favoriteItemsKeepCopiesTextPhone),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.favoriteItemsCopiesUpToDateTitlePhone),
      findsNothing,
    );
    expect(find.text(testL10n.favoriteItemsCopiesUpToDate), findsOneWidget);
    expect(find.byType(FluxerSettingsValueRow), findsNWidgets(4));
    expect(find.text(testL10n.favoriteItemsCopiesPause), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsCopiesStorageUsed), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsChooseFolder), findsNothing);
    expect(find.text(testL10n.favoriteItemsOpenFolder), findsNothing);
    expect(find.text('/var/mobile/Documents/Favorites/1'), findsNothing);
    expect(find.text(testL10n.favoriteItemsKeepCopies), findsNothing);
    expect(find.text(testL10n.favoriteItemsCopiesOnThisComputer), findsNothing);
  });

  testWidgets('phones pause and resume copying from the copies card', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      touch: true,
      copies: const FavoritesCopiesState(
        available: true,
        phone: true,
        canUseFolders: false,
        config: FavoritesCopiesConfig(enabled: true, paused: true),
        phase: FavoritesCopiesPhase.paused,
      ),
    );
    expect(find.text(testL10n.favoriteItemsCopiesResume), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        RegExp(RegExp.escape(testL10n.favoriteItemsCopiesStatus)),
      ),
      findsOneWidget,
    );
  });

  testWidgets('copies section is hidden where copies are unavailable', (
    WidgetTester tester,
  ) async {
    await _pump(tester, touch: true);

    expect(find.text(testL10n.favoriteItemsKeepCopies), findsNothing);
    expect(find.text(testL10n.favoriteItemsTransferTitle), findsOneWidget);
    expect(find.byType(FluxerSettingsSwitchItem), findsNWidgets(2));
  });

  testWidgets('selecting rows and removing them unfavorites in bulk', (
    WidgetTester tester,
  ) async {
    final FakeFavoriteItemsRepository repository = await _pump(
      tester,
      touch: false,
    );

    await tester.tap(find.text(testL10n.favoriteItemsSelect));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Cat'));
    await tester.pump();
    await tester.tap(find.text('Sunset'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text(testL10n.favoriteItemsSelectedCount(2)), findsOneWidget);

    await tester.tap(find.text(testL10n.favoriteItemsRemoveFromFavorites).last);
    await tester.pump(const Duration(milliseconds: 200));

    expect(repository.bulkUnfavorited.single.toSet(), <String>{'1', '3'});
    expect(find.text('Cat'), findsNothing);
    expect(find.text('Dog'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('long press starts selecting on touch', (
    WidgetTester tester,
  ) async {
    await _pump(tester, touch: true);

    await tester.longPress(find.text('Dog'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text(testL10n.favoriteItemsSelectedCount(1)), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsDone), findsOneWidget);

    await tester.tap(find.text(testL10n.favoriteItemsDone));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text(testL10n.favoriteItemsSelectedCount(1)), findsNothing);
  });

  for (final (int year, String added) in <(int, String)>[
    (2026, 'Dec 12'),
    (2027, 'Dec 12, 2026'),
  ]) {
    testWidgets('desktop rows open the inline editor in $year', (
      WidgetTester tester,
    ) async {
      await withClock(Clock.fixed(DateTime(year, 12, 20)), () async {
        await _pump(tester, touch: false);

        await tester.tap(find.text('Dog'));
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.text(testL10n.favoriteItemsAltText), findsOneWidget);
        expect(find.text(testL10n.favoriteItemsAddedOn(added)), findsOneWidget);
      });
    });
  }
}
