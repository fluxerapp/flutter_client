import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/device/daos/account_dao.dart';
import 'package:fluxer_app/core/database/device/daos/local_settings_dao.dart';
import 'package:fluxer_app/core/database/device/daos/pending_preferences_dao.dart';
import 'package:fluxer_app/core/database/device/daos/push_registration_dao.dart';
import 'package:fluxer_app/core/database/device/daos/recent_instances_dao.dart';
import 'package:fluxer_app/core/database/device/tables/account_summaries.dart';
import 'package:fluxer_app/core/database/device/tables/accounts.dart';
import 'package:fluxer_app/core/database/device/tables/device_state.dart';
import 'package:fluxer_app/core/database/device/tables/instance_vapid_keys.dart';
import 'package:fluxer_app/core/database/device/tables/local_settings.dart';
import 'package:fluxer_app/core/database/device/tables/pending_preferences.dart';
import 'package:fluxer_app/core/database/device/tables/push_registrations.dart';
import 'package:fluxer_app/core/database/device/tables/recent_instances.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';

part 'device_database.g.dart';

@DriftDatabase(
  tables: [
    Accounts,
    DeviceState,
    AccountSummaries,
    PushRegistrations,
    InstanceVapidKeys,
    PendingPreferences,
    LocalSettingsTable,
    RecentInstances,
  ],
  daos: [
    AccountDao,
    PushRegistrationDao,
    PendingPreferencesDao,
    LocalSettingsDao,
    RecentInstancesDao,
  ],
)
class DeviceDatabase extends _$DeviceDatabase {
  DeviceDatabase() : super(openDeviceSqliteConnection());

  DeviceDatabase.using(super.e);

  bool _opened = false;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) => m.createAll(),
    beforeOpen: (OpeningDetails details) async => _opened = true,
  );

  Future<void> settleForExit() async {
    if (!_opened) {
      return;
    }
    await customStatement('PRAGMA wal_checkpoint(PASSIVE)');
  }

  Future<void> forgetAccount(String userId) => transaction(() async {
    await accountDao.removeAccount(userId);
    await pushRegistrationDao.clearForUser(userId);
    await pendingPreferencesDao.remove(userId);
  });
}
