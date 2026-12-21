import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/device/tables/instance_vapid_keys.dart';
import 'package:fluxer_app/core/database/device/tables/push_registrations.dart';

part 'push_registration_dao.g.dart';

@DriftAccessor(tables: [PushRegistrations, InstanceVapidKeys])
class PushRegistrationDao extends DatabaseAccessor<DeviceDatabase>
    with _$PushRegistrationDaoMixin {
  PushRegistrationDao(super.attachedDatabase);

  Future<PushRegistrationRow?> getForUser(String userId) =>
      (select(pushRegistrations)
            ..where((PushRegistrations table) => table.userId.equals(userId)))
          .getSingleOrNull();

  Future<void> upsert({
    required String userId,
    required String pushSubscriptionId,
    required String endpointUrl,
    required String encryptionKey,
    required String authSecret,
    String? vapidPublicKey,
  }) => into(pushRegistrations).insertOnConflictUpdate(
    PushRegistrationsCompanion.insert(
      userId: userId,
      pushSubscriptionId: pushSubscriptionId,
      endpointUrl: endpointUrl,
      encryptionKey: encryptionKey,
      authSecret: authSecret,
      vapidPublicKey: Value(vapidPublicKey),
    ),
  );

  Future<void> clearForUser(String userId) => (delete(
    pushRegistrations,
  )..where((PushRegistrations table) => table.userId.equals(userId))).go();

  Future<void> saveVapidForInstance({
    required String instanceId,
    required String vapidPublicKey,
  }) => into(instanceVapidKeys).insertOnConflictUpdate(
    InstanceVapidKeysCompanion.insert(
      instanceId: instanceId,
      publicKey: vapidPublicKey,
    ),
  );

  Future<String?> getVapidForInstance(String instanceId) async {
    final InstanceVapidKeyRow? row =
        await (select(instanceVapidKeys)..where(
              (InstanceVapidKeys table) => table.instanceId.equals(instanceId),
            ))
            .getSingleOrNull();
    final String? key = row?.publicKey;
    return key == null || key.isEmpty ? null : key;
  }
}
