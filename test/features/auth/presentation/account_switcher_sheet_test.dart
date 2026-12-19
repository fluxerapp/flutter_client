import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/presentation/sheets/account_switcher_sheet.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_sheet/list.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_labels.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/account_entries_override.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

final List<AccountEntry> _entries = <AccountEntry>[
  testAccountEntry('ada', name: 'Ada', current: true),
  testAccountEntry(
    'ben',
    name: 'Ben',
    mentions: 2,
    loadState: AccountLoadState.unloaded,
  ),
];

class _Accounts extends AccountManager {
  @override
  AccountManagerState build() => AccountManagerState(
    accounts: [for (final AccountEntry entry in _entries) entry.account],
  );

  @override
  Future<void> loadAccounts() async {}
}

void main() {
  Future<void> pump(
    WidgetTester tester,
    Size size, {
    required bool enabled,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          ...accountEntriesOverrides(_entries),
          accountTabsEnabledProvider.overrideWithValue(enabled),
          accountManagerProvider.overrideWith(_Accounts.new),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQueryData(size: size),
            child: Scaffold(
              body: SingleChildScrollView(
                child: AccountSwitcherSheetBody(onClose: () {}),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('phones get the new sheet with the switch off', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, const Size(390, 844), enabled: false);

    expect(find.byType(AccountSheetList), findsOneWidget);
    final String label = accountEntrySemanticLabel(
      _entries.last,
      testL10n,
      showsUnloaded: false,
    );
    expect(label, isNot(contains(testL10n.accountsRailNotLoaded)));
    expect(find.bySemanticsLabel(label), findsOneWidget);
    handle.dispose();
  });

  testWidgets('phones say what is not loaded with the switch on', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, const Size(390, 844), enabled: true);
    expect(
      find.bySemanticsLabel(accountEntrySemanticLabel(_entries.last, testL10n)),
      findsOneWidget,
    );
    handle.dispose();
  });

  testWidgets('large screens keep their dialog with the switch off', (
    tester,
  ) async {
    await pump(tester, const Size(1400, 900), enabled: false);
    expect(find.byType(AccountSheetList), findsNothing);
  });
}
