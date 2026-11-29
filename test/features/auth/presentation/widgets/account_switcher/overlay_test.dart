import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/overlay.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/test_account_user_id.dart';
import '../../../../../helpers/test_l10n.dart';

final List<StoredAccount> _accounts = <StoredAccount>[
  StoredAccount(
    userId: kTestAccountUserId,
    isValid: true,
    mediaBaseUrl: 'https://media.example',
    username: 'alpha',
    globalName: 'Alpha Name',
    createdAt: DateTime.utc(2026),
  ),
  StoredAccount(
    userId: 'beta-id',
    isValid: true,
    mediaBaseUrl: 'https://media.example',
    username: 'beta',
    globalName: 'Beta Name',
    createdAt: DateTime.utc(2026, 2),
  ),
  StoredAccount(
    userId: 'gamma-id',
    isValid: false,
    mediaBaseUrl: 'https://media.example',
    username: 'gamma',
    createdAt: DateTime.utc(2026, 3),
  ),
];

class _FakeAccountManager extends AccountManager {
  @override
  AccountManagerState build() =>
      AccountManagerState(accounts: _accounts, isSwitching: false);

  @override
  Future<void> loadAccounts() async {}
}

Future<ProviderContainer> _pump(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: coreTestProviderOverrides(
        extra: <Override>[
          accountManagerProvider.overrideWith(_FakeAccountManager.new),
          inputModalityOverride(touch: false),
        ],
      ),
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(body: AccountSwitcherOverlay(onClose: () {})),
      ),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(
    tester.element(find.byType(AccountSwitcherOverlay)),
  );
}

void main() {
  testWidgets('shows display names and toggles manage mode', (
    WidgetTester tester,
  ) async {
    await _pump(tester);

    expect(find.text(testL10n.accountSelectorTitle), findsOneWidget);
    expect(find.text('Alpha Name'), findsOneWidget);
    expect(find.text('alpha'), findsOneWidget);
    expect(find.text('Beta Name'), findsOneWidget);
    expect(find.text('gamma'), findsOneWidget);

    await tester.tap(find.text(testL10n.accountManageTitle).last);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.accountSwitcherDone), findsOneWidget);

    await tester.tap(find.text(testL10n.accountSwitcherDone));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.accountSwitcherDone), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dragging a tile in manage mode saves the new order', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(tester);
    await tester.tap(find.text(testL10n.accountManageTitle).last);
    await tester.pumpAndSettle();

    final Offset from = tester.getCenter(find.text('gamma'));
    final Offset to = tester.getCenter(find.text('Alpha Name'));
    final TestGesture gesture = await tester.startGesture(from);
    for (int step = 1; step <= 10; step++) {
      await gesture.moveTo(Offset.lerp(from, to, step / 10)!);
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pumpAndSettle();

    expect(container.read(accountSwitcherOrderProvider), <String>[
      'gamma-id',
      kTestAccountUserId,
      'beta-id',
    ]);
    expect(tester.takeException(), isNull);
  });
}
