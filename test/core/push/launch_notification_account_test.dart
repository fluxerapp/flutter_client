import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/push/notification/launch_account.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_dart/export.dart';
import '../../helpers/open_test_device_database.dart';

void main() {
  late DeviceDatabase db;
  late MapAuthTokenStorage tokens;
  late AuthRepository repository;

  setUp(() {
    db = openTestDeviceDatabase();
    tokens = MapAuthTokenStorage();
    repository = AuthRepository(
      FluxerClient(Dio(BaseOptions(baseUrl: 'https://fluxer.com/api/v1'))),
      db,
      tokens,
      readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
    );
  });

  test('reads target_user_id from a launch payload', () {
    expect(
      targetUserIdFromPushPayloadJson(
        '{"url":"/channels/@me/dm-1","target_user_id":"user-b"}',
      ),
      'user-b',
    );
    expect(targetUserIdFromPushPayloadJson('{"url":"/channels/@me"}'), isNull);
  });

  test('selects the launch account before the previous session', () async {
    await db.accountDao.saveTestAccount(
      userId: 'user-a',
      username: 'ada',
      instanceSnapshotJson: const InstanceConfigSnapshot(
        apiBaseUrl: 'https://fluxer.com/api/v1',
        gatewayUrl: 'wss://gateway.fluxer.com',
        displayDomain: 'fluxer.com',
      ).toJson(),
    );
    await tokens.saveToken(userId: 'user-a', token: 'token-a');
    await db.accountDao.saveTestAccount(
      userId: 'user-b',
      username: 'bob',
      instanceSnapshotJson: const InstanceConfigSnapshot(
        apiBaseUrl: 'https://chat.example.com/api',
        gatewayUrl: 'wss://chat.example.com/gateway',
        displayDomain: 'chat.example.com',
      ).toJson(),
    );
    await tokens.saveToken(userId: 'user-b', token: 'token-b');
    await db.accountDao.setActiveUserId('user-a');
    final beforeA = await db.accountDao.getAccount('user-a');

    final bool selected = await selectStoredAccountForLaunchPayload(
      payloadJson: '{"url":"/channels/@me/dm-1","target_user_id":"user-b"}',
      dao: db.accountDao,
      readSession: repository.getSession,
    );

    expect(selected, isTrue);
    expect(await db.accountDao.getActiveUserId(), 'user-b');
    final afterA = await db.accountDao.getAccount('user-a');
    expect(afterA!.instanceSnapshotJson, beforeA!.instanceSnapshotJson);
    expect(afterA.isValid, isTrue);
  });

  test('ignores a launch account that is expired or missing', () async {
    await db.accountDao.saveTestAccount(userId: 'user-a');
    await tokens.saveToken(userId: 'user-a', token: 'token-a');
    await db.accountDao.saveTestAccount(userId: 'user-b');
    await tokens.saveToken(userId: 'user-b', token: 'token-b');
    await db.accountDao.markInvalid('user-b');
    await db.accountDao.setActiveUserId('user-a');

    expect(
      await selectStoredAccountForLaunchPayload(
        payloadJson: '{"target_user_id":"user-b"}',
        dao: db.accountDao,
        readSession: repository.getSession,
      ),
      isFalse,
    );
    expect(
      await selectStoredAccountForLaunchPayload(
        payloadJson: '{"target_user_id":"missing"}',
        dao: db.accountDao,
        readSession: repository.getSession,
      ),
      isFalse,
    );
    expect(await db.accountDao.getActiveUserId(), 'user-a');
  });
}
