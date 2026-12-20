import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_menu/loaded_accounts.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_menu/row.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/shell/providers/account_rail_available_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/account_entries_override.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  Future<ProviderContainer> pump(
    WidgetTester tester,
    List<AccountEntry> entries, {
    bool barAvailable = true,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(1200, 900);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          ...accountEntriesOverrides(entries),
          accountRailAvailableProvider.overrideWithValue(barAvailable),
          favoritesEnabledProvider.overrideWithValue(false),
        ],
        child: MediaQuery(
          data: const MediaQueryData(size: Size(1200, 900)),
          child: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: 280,
                child: LoadedAccountsMenu(onClose: () {}),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return ProviderScope.containerOf(
      tester.element(find.byType(LoadedAccountsMenu)),
    );
  }

  testWidgets('lists the open account first, with mentions and hosts', (
    tester,
  ) async {
    await pump(tester, <AccountEntry>[
      testAccountEntry('ben', name: 'Ben', mentions: 3),
      testAccountEntry(
        'cy',
        name: 'Cy',
        domain: 'chat.example.org',
        current: true,
      ),
    ]);
    final List<AccountMenuRow> rows = tester
        .widgetList<AccountMenuRow>(find.byType(AccountMenuRow))
        .toList();
    expect(rows.map((AccountMenuRow row) => row.account.userId), <String>[
      'cy',
      'ben',
    ]);
    expect(find.text('3'), findsOneWidget);
    expect(find.text(testL10n.accountActive), findsOneWidget);
    expect(find.text(rows.last.account.instanceDomain), findsOneWidget);
  });

  testWidgets('hides and shows the account bar', (tester) async {
    final ProviderContainer container = await pump(tester, <AccountEntry>[
      testAccountEntry('ada', current: true),
      testAccountEntry('ben'),
    ]);
    final provider = deviceFlagProvider(LocalSettingKeys.accountBarHidden);

    await tester.tap(find.text(testL10n.accountsRailHide));
    await tester.pumpAndSettle();
    expect(container.read(provider), isTrue);

    await tester.tap(find.text(testL10n.accountsRailShow));
    await tester.pumpAndSettle();
    expect(container.read(provider), isFalse);
  });

  testWidgets('one account has no bar to hide', (tester) async {
    await pump(tester, <AccountEntry>[
      testAccountEntry('ada', current: true),
    ], barAvailable: false);
    expect(find.text(testL10n.accountsRailHide), findsNothing);
    expect(find.text(testL10n.accountAdd), findsOneWidget);
  });
}
