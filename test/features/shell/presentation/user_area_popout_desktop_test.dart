import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_menu/loaded_accounts.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/profile/providers/own_badges_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/user_area_popout.dart';
import 'package:fluxer_app/features/shell/providers/account_rail_available_provider.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/user_profile.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/account_entries_override.dart';
import '../../../helpers/input_modality_override.dart';
import '../../../helpers/instance_runtime_config_override.dart';
import '../../../helpers/test_l10n.dart';

const String _kUserId = '1';

class _FakeUserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: _kUserId,
    username: 'tester',
    displayName: 'Tester',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _FakeAccountManager extends AccountManager {
  @override
  AccountManagerState build() =>
      const AccountManagerState(accounts: <StoredAccount>[]);

  @override
  Future<void> loadAccounts() async {}
}

Widget _app(List<Override> overrides) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: [
      inputModalityOverride(touch: false),
      instanceRuntimeConfigOverride(),
      userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
      ...overrides,
      accountManagerProvider.overrideWith(_FakeAccountManager.new),
      voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
      ownProfileBadgesProvider.overrideWithValue(
        const <ProfileBadgeResponse>[],
      ),
      userPresenceProvider(
        _kUserId,
      ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
      currentUserCachedProfileProvider.overrideWithValue(
        const CurrentUserCachedProfile(
          id: _kUserId,
          username: 'tester',
          discriminator: '0001',
          globalName: 'Tester',
          avatar: null,
          avatarColor: 0x4641D9,
          bio: 'Building things on the internet.',
          pronouns: 'they/them',
          accentColor: 0x4641D9,
          banner: null,
          publicFlags: 0,
        ),
      ),
    ],
    child: RepaintBoundary(
      key: const ValueKey<String>('root'),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: Align(
            alignment: const Alignment(-0.95, 0.95),
            child: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? _) =>
                  TextButton(
                    onPressed: () =>
                        unawaited(UserAreaPopout.show(context, ref)),
                    child: const Text('Open'),
                  ),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<void> _open(
  WidgetTester tester, {
  List<Override> overrides = const <Override>[],
}) async {
  tester.view.physicalSize = const Size(1000, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_app(overrides));
  await tester.pump();
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the profile card with the web action group', (
    tester,
  ) async {
    await _open(tester);

    expect(find.byType(FluxerDesktopPopoutPanel), findsOneWidget);
    expect(find.text('Tester'), findsOneWidget);
    expect(find.byType(MessageMarkdown), findsOneWidget);
    expect(find.text('Set custom status'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);
    expect(find.text('Switch accounts'), findsOneWidget);
    expect(find.text('Copy user ID'), findsOneWidget);
    expect(find.text('Copy voice diagnostics'), findsOneWidget);
    expect(find.text('In a call'), findsNothing);
    expect(find.text('Edit profile'), findsOneWidget);
    expect(find.text('Do not disturb'), findsNothing);
    final Rect open = tester.getRect(find.text('Open'));
    expect(
      tester.getBottomLeft(find.byType(FluxerDesktopPopoutPanel)).dy,
      lessThanOrEqualTo(open.top),
    );
  });

  testWidgets('hovering status opens the status flyout, leaving closes it', (
    tester,
  ) async {
    await _open(tester);
    final TestGesture mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    addTearDown(mouse.removePointer);
    final Offset statusRow = tester.getCenter(find.text('Online'));
    await mouse.addPointer(location: statusRow);
    await tester.pumpAndSettle();

    expect(find.text('Do not disturb'), findsOneWidget);
    final Offset flyoutRow = tester.getCenter(find.text('Do not disturb'));
    expect(flyoutRow.dx, greaterThan(statusRow.dx));

    await mouse.moveTo(const Offset(990, 10));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('Do not disturb'), findsNothing);
  });

  testWidgets('moving from status into its flyout keeps it open', (
    tester,
  ) async {
    await _open(tester);
    final TestGesture mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: tester.getCenter(find.text('Online')));
    await tester.pumpAndSettle();
    await mouse.moveTo(tester.getCenter(find.text('Do not disturb')));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('Do not disturb'), findsOneWidget);
  });

  testWidgets('the account list opens from the keyboard and by click', (
    tester,
  ) async {
    await _open(
      tester,
      overrides: <Override>[
        ...accountEntriesOverrides(<AccountEntry>[
          testAccountEntry('ada', name: 'Ada', current: true),
          testAccountEntry('ben', name: 'Ben'),
        ]),
        accountRailAvailableProvider.overrideWithValue(true),
        favoritesEnabledProvider.overrideWithValue(false),
      ],
    );
    final Finder row = find.text(testL10n.profileTabMenuSwitchAccounts);
    expect(find.byType(LoadedAccountsMenu), findsNothing);

    Focus.of(tester.element(row)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(LoadedAccountsMenu), findsOneWidget);
    expect(
      primaryFocus!.context!
          .findAncestorWidgetOfExactType<LoadedAccountsMenu>(),
      isNotNull,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    if (row.evaluate().isEmpty) {
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.byType(LoadedAccountsMenu), findsOneWidget);
  });
}
