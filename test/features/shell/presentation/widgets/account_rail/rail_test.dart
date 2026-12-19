import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_labels.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/entry.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/hint.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/rail.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/account_entries_override.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

class _Accounts extends AccountManager {
  @override
  AccountManagerState build() => const AccountManagerState(accounts: []);

  @override
  Future<void> loadAccounts() async {}
}

void main() {
  final List<AccountEntry> entries = <AccountEntry>[
    testAccountEntry('ada', name: 'Ada', current: true),
    testAccountEntry('ben', name: 'Ben', mentions: 12),
    testAccountEntry(
      'cy',
      name: 'Cy',
      domain: 'chat.example.org',
      unread: true,
    ),
    testAccountEntry(
      'dee',
      name: 'Dee',
      domain: 'chat.example.org',
      loadState: AccountLoadState.unloaded,
    ),
  ];

  Future<void> pump(WidgetTester tester, {List<AccountEntry>? shown}) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          ...accountEntriesOverrides(shown ?? entries),
          accountManagerProvider.overrideWith(_Accounts.new),
        ],
        child: const Scaffold(
          body: Align(
            alignment: AlignmentDirectional.topStart,
            child: SizedBox(
              width: AccountRail.kWidth,
              child: AccountRail(header: SizedBox.shrink()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('names every account with its state', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester);

    for (final AccountEntry entry in entries) {
      expect(
        find.bySemanticsLabel(accountEntrySemanticLabel(entry, testL10n)),
        findsOneWidget,
      );
    }
    final Finder add = find.bySemanticsLabel(testL10n.accountAdd);
    expect(add, findsOneWidget);
    expect(tester.getSemantics(add).rect.height, lessThan(60));
    handle.dispose();
  });

  testWidgets('labels only groups on other instances', (tester) async {
    await pump(tester);
    expect(find.text('example'), findsOneWidget);
  });

  testWidgets('caps the badge at nine', (tester) async {
    await pump(tester);
    expect(find.text('9+'), findsOneWidget);
  });

  testWidgets('arrow keys move between accounts and the add button', (
    tester,
  ) async {
    await pump(tester);
    AccountRail.requestFocus();
    await tester.pump();

    String? focused() => primaryFocus?.context
        ?.findAncestorWidgetOfExactType<AccountRailEntry>()
        ?.entry
        .account
        .userId;

    expect(focused(), 'ada');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(focused(), 'ben');
    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    await tester.pump();
    expect(focused(), isNull);
    expect(primaryFocus?.hasPrimaryFocus, isTrue);
  });

  testWidgets('hovering shows who the account is', (tester) async {
    await pump(tester);
    final TestPointer mouse = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(
      mouse.hover(tester.getCenter(find.byType(AccountRailEntry).last)),
    );
    await tester.pump();

    expect(find.byType(AccountRailHint), findsOneWidget);
    expect(find.text('Dee'), findsOneWidget);
    expect(find.text(testL10n.accountsRailNotLoaded), findsOneWidget);
  });
}
