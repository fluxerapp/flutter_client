import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/notifications/linux_notification_details.dart';

Map<String, Object?> _hints(LinuxNotificationDetails? details) => {
  for (final hint in [...?details?.customHints]) hint.name: hint.value.value,
};

void main() {
  group('linuxNotificationDetailsFor', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('ties canary notifications to the canary launcher entry', () {
      expect(
        _hints(linuxNotificationDetailsFor(AppBuildEnvironment.canary)),
        containsPair('desktop-entry', 'com.fluxer.oxygen.canary'),
        reason: 'canary installs com.fluxer.oxygen.canary.desktop',
      );
    });

    test('ties stable notifications to the shared launcher entry', () {
      expect(
        _hints(linuxNotificationDetailsFor(AppBuildEnvironment.stable)),
        containsPair('desktop-entry', 'com.fluxer.oxygen'),
        reason: 'stable installs com.fluxer.oxygen.desktop',
      );
    });

    test('ties beta notifications to the shared launcher entry', () {
      expect(
        _hints(linuxNotificationDetailsFor(AppBuildEnvironment.beta)),
        containsPair('desktop-entry', 'com.fluxer.oxygen'),
        reason: 'beta installs com.fluxer.oxygen.desktop',
      );
    });

    test('names the canary channel in place of the pubspec name', () {
      expect(
        _hints(linuxNotificationDetailsFor(AppBuildEnvironment.canary)),
        containsPair('x-kde-display-appname', 'Fluxer Oxygen Canary'),
        reason: 'Plasma heads the notification with this name over app_name',
      );
    });

    test('sends the author avatar as the notification image', () {
      expect(
        _hints(
          linuxNotificationDetailsFor(
            AppBuildEnvironment.stable,
            imagePath: '/tmp/avatar 1.png',
          ),
        ),
        containsPair('image-path', 'file:///tmp/avatar%201.png'),
        reason: 'GNOME Shell shows only image hints once the app resolves',
      );
    });

    test('gives other platforms no Linux details', () {
      for (final TargetPlatform platform in <TargetPlatform>[
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.macOS,
        TargetPlatform.windows,
      ]) {
        debugDefaultTargetPlatformOverride = platform;
        expect(
          linuxNotificationDetailsFor(AppBuildEnvironment.canary),
          isNull,
          reason: '$platform notifications must not change',
        );
      }
    });
  });
}
