import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'database_provider.g.dart';

final Provider<String?> sessionAccountIdProvider = Provider<String?>(
  (Ref ref) => null,
);

@Riverpod(keepAlive: true)
DeviceDatabase deviceDatabase(Ref ref) {
  final DeviceDatabase database = DeviceDatabase();
  ref.onDispose(database.close);
  return database;
}

@Riverpod(keepAlive: true)
FluxerDatabase fluxerDatabase(Ref ref) {
  final FluxerDatabase database = openAccountDatabase(
    ref.read(deviceDatabaseProvider),
    ref.read(sessionAccountIdProvider),
  );
  ref.onDispose(database.close);
  return database;
}

FluxerDatabase openAccountDatabase(DeviceDatabase device, String? accountId) =>
    accountId == null
    ? FluxerDatabase.signedOut()
    : FluxerDatabase.account(
        accountId,
        takeStagedPreferences: stagedPreferencesTaker(device, accountId),
      );

StagedPreferencesTaker stagedPreferencesTaker(
  DeviceDatabase device,
  String accountId,
) => (Future<void> Function(Map<String, Object?> values) adopt) async {
  final Map<String, Object?>? staged = await device.pendingPreferencesDao
      .getFor(accountId);
  if (staged == null) {
    return;
  }
  await adopt(staged);
  await device.pendingPreferencesDao.remove(accountId);
};
