import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/instance/maintenance_active_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/sheets/account_switcher_sheet.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/shell/domain/service_status_incident.dart';
import 'package:fluxer_app/features/shell/domain/service_status_maintenance.dart';
import 'package:fluxer_app/features/shell/presentation/reconnecting_screen.dart';
import 'package:fluxer_app/features/shell/providers/service_status/incident_provider.dart';
import 'package:fluxer_app/features/shell/providers/service_status/maintenance_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/open_test_database.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

class _SignedIn extends AuthState {
  @override
  bool build() => true;
}

class _NoopIncidentRead extends ServiceStatusIncidentRead {
  @override
  ServiceStatusIncident? build() => null;

  @override
  Future<void> refresh() async {}
}

class _NoMaintenance extends ServiceStatusMaintenanceRead {
  @override
  ServiceStatusMaintenance? build() => null;

  @override
  Future<void> refresh() async {}
}

class _MaintenanceInProgress extends ServiceStatusMaintenanceRead {
  @override
  ServiceStatusMaintenance? build() => ServiceStatusMaintenance(
    id: 'maintenance',
    status: ServiceStatusMaintenanceStatus.inProgress,
    start: DateTime.now().subtract(const Duration(minutes: 10)),
    durationMinutes: 60,
    url: 'https://fluxerstatus.com/maintenance',
  );

  @override
  Future<void> refresh() async {}
}

class _MaintenanceFlagOn extends InstanceMaintenanceActive {
  @override
  bool build() => true;
}

class _OneAccount extends AccountManager {
  @override
  AccountManagerState build() => const AccountManagerState(
    accounts: <StoredAccount>[
      StoredAccount(
        userId: '1',
        username: 'flux',
        isValid: true,
        mediaBaseUrl: 'https://fluxerusercontent.com',
        displayDomain: _domain,
      ),
    ],
  );

  @override
  Future<void> loadAccounts() async {}
}

class _NoAccounts extends AccountManager {
  @override
  AccountManagerState build() =>
      const AccountManagerState(accounts: <StoredAccount>[]);

  @override
  Future<void> loadAccounts() async {}
}

const String _domain = 'fluxer.example';

late FluxerDatabase _database;

List<Override> _overrides({
  required ServiceStatusMaintenanceRead Function() maintenance,
  required AccountManager Function() accounts,
  bool maintenanceActive = false,
}) {
  return <Override>[
    if (maintenanceActive)
      instanceMaintenanceActiveProvider.overrideWith(_MaintenanceFlagOn.new),
    fluxerDatabaseProvider.overrideWithValue(_database),
    authStateProvider.overrideWith(_SignedIn.new),
    serviceStatusIncidentReadProvider.overrideWith(_NoopIncidentRead.new),
    serviceStatusMaintenanceReadProvider.overrideWith(maintenance),
    activeInstanceDisplayDomainProvider.overrideWithValue(_domain),
    accountManagerProvider.overrideWith(accounts),
    accountSummariesProvider.overrideWith(
      (Ref ref) => Stream<Map<String, AccountSummaryRow>>.value(
        const <String, AccountSummaryRow>{},
      ),
    ),
  ];
}

void main() {
  setUp(() {
    _database = openTestDatabase();
  });

  testWidgets('signed in without a token never builds the gateway', (
    tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(
          maintenance: _NoMaintenance.new,
          accounts: _NoAccounts.new,
        ),
        child: const ReconnectingScreen(),
      ),
    );
    await tester.pump();
    await tester.pump();

    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(ReconnectingScreen)),
    );
    expect(container.read(fluxerAuthTokenProvider), isNull);
    expect(container.read(gatewayConnectionProvider.exists), isFalse);
    expect(
      find.text(testL10n.instanceUnavailableTitle(_domain)),
      findsOneWidget,
    );
    expect(find.text(testL10n.instanceUnavailableBody), findsOneWidget);

    container.read(appUiForegroundProvider.notifier).setResumed(false);
    await tester.pump();
    container.read(appUiForegroundProvider.notifier).setResumed(true);
    await tester.pump();
    await tester.pump(kReconnectingScreenRetryInterval);

    expect(container.read(gatewayConnectionProvider.exists), isFalse);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('maintenance in progress explains the outage', (tester) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(
          maintenance: _MaintenanceInProgress.new,
          accounts: _NoAccounts.new,
          maintenanceActive: true,
        ),
        child: const ReconnectingScreen(),
      ),
    );
    await tester.pump();

    expect(find.text(testL10n.instanceMaintenanceTitle), findsOneWidget);
    expect(
      find.text(testL10n.instanceMaintenanceBody(_domain)),
      findsOneWidget,
    );
    expect(find.text(testL10n.instanceMaintenanceDetails), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is Text &&
            (widget.data?.startsWith('Expected back around') ?? false),
      ),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('maintenance for another instance is not shown', (tester) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(
          maintenance: _MaintenanceInProgress.new,
          accounts: _NoAccounts.new,
        ),
        child: const ReconnectingScreen(),
      ),
    );
    await tester.pump();

    expect(
      find.text(testL10n.instanceUnavailableTitle(_domain)),
      findsOneWidget,
    );
    expect(find.text(testL10n.instanceMaintenanceTitle), findsNothing);
    expect(find.text(testL10n.instanceMaintenanceDetails), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('switch accounts opens the account switcher', (tester) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(
          maintenance: _NoMaintenance.new,
          accounts: _OneAccount.new,
        ),
        child: const ReconnectingScreen(),
      ),
    );
    await tester.pump();

    await tester.tap(find.text(testL10n.profileTabMenuSwitchAccounts));
    await tester.pumpAndSettle();

    expect(find.byType(AccountSwitcherSheetBody), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
