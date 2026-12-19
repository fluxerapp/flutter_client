import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/daos/account_dao.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';

DeviceDatabase openTestDeviceDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final DeviceDatabase database = DeviceDatabase.using(NativeDatabase.memory());
  addTearDown(
    () => database.close().timeout(
      const Duration(seconds: 2),
      onTimeout: database.executor.close,
    ),
  );
  return database;
}

extension TestAccounts on AccountDao {
  Future<void> saveTestAccount({
    required String userId,
    String? username,
    String? discriminator,
    String? avatar,
    String? instanceSnapshotJson,
    bool active = true,
  }) async {
    await saveAccount(
      userId: userId,
      username: username,
      discriminator: discriminator,
      avatar: avatar,
      instanceSnapshotJson: instanceSnapshotJson,
    );
    if (active) {
      await setActiveUserId(userId);
    }
  }
}
