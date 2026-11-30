import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';

class _OfflineLinuxPlugin extends LinuxFlutterLocalNotificationsPlugin {
  @override
  Future<bool?> initialize({
    required LinuxInitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
  }) async => true;
}

void main() {
  group('LocalPushNotifications', () {
    test('does not ask the Linux plugin for launch details', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      FlutterLocalNotificationsPlatform.instance = _OfflineLinuxPlugin();
      final List<String> logs = <String>[];
      final DebugPrintCallback previous = debugPrint;
      debugPrint = (String? message, {int? wrapWidth}) => logs.add('$message');
      addTearDown(() => debugPrint = previous);

      final bool ready = await LocalPushNotifications().ensureInitialized(
        onNotificationTap: (_) {},
      );

      expect(ready, isTrue, reason: 'the Linux plugin initialized');
      expect(
        logs.where((String line) => line.contains('launch payload')),
        isEmpty,
        reason: 'the Linux plugin throws UnimplementedError for launch details',
      );
    });
  });
}
