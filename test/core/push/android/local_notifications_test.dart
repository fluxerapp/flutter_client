import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';

import '../../../helpers/test_l10n.dart';

class _OfflineLinuxPlugin extends LinuxFlutterLocalNotificationsPlugin {
  @override
  Future<bool?> initialize({
    required LinuxInitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
  }) async => true;
}

class _RecordingLinuxPlugin extends _OfflineLinuxPlugin {
  final List<LinuxNotificationDetails?> shown = <LinuxNotificationDetails?>[];

  @override
  Future<void> show({
    required int id,
    String? title,
    String? body,
    LinuxNotificationDetails? notificationDetails,
    String? payload,
  }) async => shown.add(notificationDetails);
}

class _GermanL10n extends Fake implements FluxerLocalizations {
  @override
  String get notificationOpenAction => 'Öffnen';
}

void main() {
  group('LocalPushNotifications', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('does not ask the Linux plugin for launch details', () async {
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

    test(
      'labels a Linux desktop message click in the given language',
      () async {
        final _RecordingLinuxPlugin plugin = _RecordingLinuxPlugin();
        FlutterLocalNotificationsPlatform.instance = plugin;

        await LocalPushNotifications().showDesktopMessage(
          id: 1,
          title: 'Ada',
          body: 'hi',
          payload: const <String, String>{'channel_id': '1'},
          l10n: _GermanL10n(),
        );

        expect(
          plugin.shown.single?.defaultActionName,
          'Öffnen',
          reason: 'the Notify default action label follows the app language',
        );
      },
    );
  }, skip: !Platform.isLinux);
}
