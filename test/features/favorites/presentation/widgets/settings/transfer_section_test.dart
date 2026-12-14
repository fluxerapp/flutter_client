import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/transfer_section.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../support/favorite_fixtures.dart';
import '../../../support/picker_harness.dart';

class _FixedTransfer extends FavoritesTransferNotifier {
  _FixedTransfer(this.fixed);

  final FavoritesTransferState fixed;

  @override
  FavoritesTransferState build() => fixed;
}

Future<void> _pump(WidgetTester tester, FavoritesTransferState transfer) async {
  const Size size = Size(390, 900);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final List<FavoriteItemWire> items = <FavoriteItemWire>[
    favoritePickerWire('1', 'image', 'Cat'),
  ];
  final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
    state: favoritesStateFixture(total: items.length),
    bootItems: items,
  );
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        favoritesEnabledProvider.overrideWithValue(true),
        favoriteItemsRepositoryProvider.overrideWithValue(repository),
        favoritesTransferProvider.overrideWith(() => _FixedTransfer(transfer)),
        inputModalityOverride(touch: true),
      ],
      child: const MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: true),
        child: Material(
          child: SingleChildScrollView(child: FavoritesTransferSection()),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  testWidgets('phones show export and import as rows in a card', (
    WidgetTester tester,
  ) async {
    await _pump(tester, const FavoritesTransferState());
    expect(find.byType(FluxerMenuGroup), findsOneWidget);
    expect(
      find.widgetWithText(
        FluxerBottomSheetMenuItem,
        testL10n.favoriteItemsExport,
      ),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(
        FluxerBottomSheetMenuItem,
        testL10n.favoriteItemsImport,
      ),
      findsOneWidget,
    );
    expect(find.text(testL10n.cancel), findsNothing);
  });

  testWidgets('phones show progress and cancel while a transfer runs', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      const FavoritesTransferState(
        kind: FavoritesTransferKind.export,
        done: 12,
        total: 40,
      ),
    );
    expect(
      find.text(testL10n.favoriteItemsExportProgress(12, 40)),
      findsOneWidget,
    );
    expect(find.text(testL10n.cancel), findsOneWidget);
  });
}
