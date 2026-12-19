import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/app_session_hooks.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/providers/add_account_instance_guard_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/open_test_device_database.dart';

void main() {
  late DeviceDatabase device;

  setUp(() => device = openTestDeviceDatabase());

  AccountSession session(String accountId) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        deviceDatabaseProvider.overrideWithValue(device),
        sessionAccountIdProvider.overrideWithValue(accountId),
      ],
    );
    addTearDown(container.dispose);
    return AccountSession(
      accountId: accountId,
      container: container,
      database: openTestDatabase(),
      navigatorKeys: ShellNavigatorKeys(),
    );
  }

  testWidgets('leaving closes open sheets and keeps the page below', (
    tester,
  ) async {
    final AccountSession first = session('a');
    await tester.pumpWidget(
      MaterialApp(
        home: Navigator(
          key: first.navigatorKeys.root,
          pages: const <Page<void>>[MaterialPage<void>(child: Text('page'))],
          onDidRemovePage: (_) {},
        ),
      ),
    );
    bool closed = false;
    first.navigatorKeys.root.currentState!
        .push<void>(
          MaterialPageRoute<void>(builder: (_) => const Text('sheet')),
        )
        .whenComplete(() => closed = true)
        .ignore();
    await tester.pumpAndSettle();
    expect(find.text('sheet'), findsOneWidget);

    AppSessionHooks().leaving(first, session('b'));
    await tester.pumpAndSettle();

    expect(closed, isTrue);
    expect(find.text('page'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('leaving ends an unfinished sign-in', (tester) async {
    final AccountSession first = session('a');
    final InstanceConfigSnapshot own = first.container.read(
      activeInstanceProvider,
    );
    first.container.read(addAccountInstanceGuardProvider.notifier).arm(own);
    first.container
        .read(activeInstanceProvider.notifier)
        .applySnapshot(
          const InstanceConfigSnapshot(
            apiBaseUrl: 'https://api.example.org/v1',
            gatewayUrl: 'wss://gateway.example.org',
            displayDomain: 'example.org',
          ),
        );

    AppSessionHooks().leaving(first, session('b'));

    expect(first.container.read(addAccountInstanceGuardProvider), isNull);
    expect(first.container.read(activeInstanceProvider), own);
  });

  test('a background account reads a changed device setting again', () {
    final ProviderContainer background = session('a').container;
    final LocalSettingsStore settings = background.read(
      localSettingsStoreProvider,
    );
    expect(
      background.read(notificationPreferencesProvider).notificationsEnabled,
      isTrue,
    );
    settings.write(LocalSettingKeys.notificationsEnabled, false);
    AppSessionHooks().deviceSettingsChanged(
      AccountSession(
        accountId: 'a',
        container: background,
        database: openTestDatabase(),
        navigatorKeys: ShellNavigatorKeys(),
      ),
    );
    expect(
      background.read(notificationPreferencesProvider).notificationsEnabled,
      isFalse,
    );
  });
}
