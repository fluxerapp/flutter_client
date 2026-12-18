import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/launch_account.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/open_test_database.dart';

class _TappedAndroidPlugin extends AndroidFlutterLocalNotificationsPlugin {
  @override
  Future<bool> initialize({
    required AndroidInitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
    DidReceiveBackgroundNotificationResponseCallback?
    onDidReceiveBackgroundNotificationResponse,
  }) async => true;

  @override
  Future<void> createNotificationChannel(
    AndroidNotificationChannel notificationChannel,
  ) async {}

  @override
  Future<NotificationAppLaunchDetails?>
  getNotificationAppLaunchDetails() async {
    return const NotificationAppLaunchDetails(
      true,
      notificationResponse: NotificationResponse(
        notificationResponseType: NotificationResponseType.selectedNotification,
        payload: '{"url":"/channels/@me/dm-1","target_user_id":"user-a"}',
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.android);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('a tapped notification only picks the account once', () async {
    FlutterLocalNotificationsPlatform.instance = _TappedAndroidPlugin();
    final FluxerDatabase db = openTestDatabase();
    final MapAuthTokenStorage tokens = MapAuthTokenStorage();
    final AuthRepository repository = AuthRepository(
      FluxerClient(Dio(BaseOptions(baseUrl: 'https://fluxer.com/api/v1'))),
      db,
      tokens,
      readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
    );
    for (final String userId in <String>['user-a', 'user-b']) {
      await db.authSessionDao.saveSessionMetadata(userId: userId);
      await tokens.saveToken(userId: userId, token: 'token-$userId');
    }

    Future<bool> selectOnStartup() async {
      return await selectStoredAccountForLaunchPayload(
        payloadJson: await LocalPushNotifications().takeLaunchPayload(),
        dao: db.authSessionDao,
        readSession: repository.getSession,
      );
    }

    expect(await selectOnStartup(), isTrue);
    expect((await db.authSessionDao.getActiveSession())?.userId, 'user-a');

    await db
        .update(db.authSessions)
        .write(AuthSessionsCompanion(lastActive: Value(DateTime.utc(2020))));
    await db.authSessionDao.touchSession('user-b');

    expect(await selectOnStartup(), isFalse);
    expect((await db.authSessionDao.getActiveSession())?.userId, 'user-b');
  });
}
