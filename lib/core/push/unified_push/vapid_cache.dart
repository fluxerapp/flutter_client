import 'package:fluxer_app/core/database/background_databases.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';

bool hasUnifiedPushVapid(String? vapid) => vapid != null && vapid.isNotEmpty;

Future<String?> readCachedUnifiedPushVapidPublicKey(String instanceId) =>
    withDeviceDatabaseIfReady<String>(
      (DeviceDatabase database) =>
          database.pushRegistrationDao.getVapidForInstance(instanceId),
    );

Future<void> writeCachedUnifiedPushVapidPublicKey(
  String instanceId,
  String vapidPublicKey,
) async {
  if (instanceId.isEmpty || vapidPublicKey.isEmpty) {
    return;
  }
  await withDeviceDatabaseIfReady<void>(
    (DeviceDatabase database) =>
        database.pushRegistrationDao.saveVapidForInstance(
          instanceId: instanceId,
          vapidPublicKey: vapidPublicKey,
        ),
  );
}
