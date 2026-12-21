import 'package:flutter/semantics.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_sheet/list.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_sheet/row.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_labels.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/app_bottom_nav_bar.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/account_entries_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/open_test_device_database.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _RecordingAccounts extends AccountManager {
  final List<String> opened = <String>[];

  @override
  AccountManagerState build() => const AccountManagerState(accounts: []);

  @override
  Future<void> loadAccounts() async {}

  @override
  Future<void> switchToAccount(
    String userId, {
    bool ignoreIfPending = false,
    String? path,
  }) async => opened.add(userId);
}

void main() {
  final List<AccountEntry> entries = <AccountEntry>[
    testAccountEntry('ada', name: 'Ada', current: true),
    testAccountEntry('ben', name: 'Ben', mentions: 2),
    testAccountEntry('cy', name: 'Cy'),
  ];

  Future<_RecordingAccounts> pump(
    WidgetTester tester,
    Widget child, {
    List<AccountEntry>? shown,
    TextDirection direction = TextDirection.ltr,
  }) async {
    final FluxerDatabase database = openTestDatabase();
    final device = openTestDeviceDatabase();
    final _RecordingAccounts accounts = _RecordingAccounts();
    await tester.binding.setSurfaceSize(const Size(390, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          ...accountEntriesOverrides(shown ?? entries),
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(device),
          accountManagerProvider.overrideWith(() => accounts),
          voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
          appIconBadgeProvider.overrideWithValue(null),
          userSettingsViewModelProvider.overrideWithValue(
            const UserSettingsViewState(
              userId: 'ada',
              username: 'ada',
              displayName: 'Ada',
              discriminator: '0001',
              avatar: null,
              avatarColor: null,
              memberSince: null,
              status: 'online',
              messageDisplayCompact: false,
              developerMode: false,
              trustedDomains: <String>[],
            ),
          ),
          userPresenceProvider('ada').overrideWithBuild((_, _) => null),
        ],
        child: Directionality(
          textDirection: direction,
          child: Scaffold(body: child),
        ),
      ),
    );
    await tester.pump();
    return accounts;
  }

  Widget bar() => Align(
    alignment: Alignment.bottomCenter,
    child: AppBottomNavBar(currentIndex: 0, onBranchSelected: (_) {}),
  );

  Future<void> swipe(WidgetTester tester, double dx) async {
    await tester.timedDrag(
      find.text(testL10n.navYou),
      Offset(dx, 0),
      const Duration(milliseconds: 400),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('swiping the You tab moves to the next or previous account', (
    tester,
  ) async {
    final _RecordingAccounts accounts = await pump(tester, bar());
    await swipe(tester, -80);
    await swipe(tester, 80);
    expect(accounts.opened, <String>['ben', 'cy']);
  });

  testWidgets('the swipe is mirrored right to left', (tester) async {
    final _RecordingAccounts accounts = await pump(
      tester,
      bar(),
      direction: TextDirection.rtl,
    );
    await swipe(tester, 80);
    expect(accounts.opened, <String>['ben']);
  });

  testWidgets('a short slow drag does nothing', (tester) async {
    final _RecordingAccounts accounts = await pump(tester, bar());
    await tester.timedDrag(
      find.text(testL10n.navYou),
      const Offset(-26, 0),
      const Duration(milliseconds: 900),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(accounts.opened, isEmpty);
  });

  testWidgets('a single account has no swipe', (tester) async {
    final _RecordingAccounts accounts = await pump(
      tester,
      bar(),
      shown: entries.take(1).toList(),
    );
    await swipe(tester, -80);
    expect(accounts.opened, isEmpty);
  });

  testWidgets('the You tab offers the switch to screen readers', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, bar());
    final Finder you = find.bySemanticsLabel(testL10n.navYou);
    expect(
      tester.getSemantics(you),
      isSemantics(
        label: testL10n.navYou,
        value: testL10n.accountOtherActivity(2),
        customActions: <CustomSemanticsAction>[
          CustomSemanticsAction(label: testL10n.accountSwitchNext),
          CustomSemanticsAction(label: testL10n.accountSwitchPrevious),
        ],
      ),
    );
    handle.dispose();
  });

  testWidgets('the sheet lists accounts and opens the tapped one', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    bool closed = false;
    final _RecordingAccounts accounts = await pump(
      tester,
      AccountSheetList(onClose: () => closed = true),
    );
    expect(find.byType(AccountSheetRow), findsNWidgets(3));
    for (final AccountEntry entry in entries) {
      expect(
        find.bySemanticsLabel(accountEntrySemanticLabel(entry, testL10n)),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(
          testL10n.accountOptionsFor(entry.account.displayName),
        ),
        findsOneWidget,
      );
    }
    await tester.tap(find.text('Cy'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(accounts.opened, <String>['cy']);
    expect(closed, isTrue);
    handle.dispose();
  });
}
