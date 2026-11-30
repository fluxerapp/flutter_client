import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/notifications/linux_notification_details.dart';

import '../../../helpers/test_l10n.dart';

class _GermanL10n extends Fake implements FluxerLocalizations {
  @override
  String get notificationOpenAction => 'Öffnen';
}

Map<String, Object?> _hints(LinuxNotificationDetails? details) => {
  for (final hint in [...?details?.customHints]) hint.name: hint.value.value,
};

void main() {
  group('linuxNotificationDetailsFor', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('ties canary notifications to the canary launcher entry', () {
      expect(
        _hints(
          linuxNotificationDetailsFor(
            AppBuildEnvironment.canary,
            l10n: testL10n,
          ),
        ),
        containsPair('desktop-entry', 'com.fluxer.oxygen.canary'),
        reason: 'canary installs com.fluxer.oxygen.canary.desktop',
      );
    });

    test('ties stable notifications to the shared launcher entry', () {
      expect(
        _hints(
          linuxNotificationDetailsFor(
            AppBuildEnvironment.stable,
            l10n: testL10n,
          ),
        ),
        containsPair('desktop-entry', 'com.fluxer.oxygen'),
        reason: 'stable installs com.fluxer.oxygen.desktop',
      );
    });

    test('ties beta notifications to the shared launcher entry', () {
      expect(
        _hints(
          linuxNotificationDetailsFor(AppBuildEnvironment.beta, l10n: testL10n),
        ),
        containsPair('desktop-entry', 'com.fluxer.oxygen'),
        reason: 'beta installs com.fluxer.oxygen.desktop',
      );
    });

    test('names the canary channel in place of the pubspec name', () {
      expect(
        _hints(
          linuxNotificationDetailsFor(
            AppBuildEnvironment.canary,
            l10n: testL10n,
          ),
        ),
        containsPair('x-kde-display-appname', 'Fluxer Oxygen Canary'),
        reason: 'Plasma heads the notification with this name over app_name',
      );
    });

    test('sends the author avatar as the notification image', () {
      expect(
        _hints(
          linuxNotificationDetailsFor(
            AppBuildEnvironment.stable,
            l10n: testL10n,
            imagePath: '/tmp/avatar 1.png',
          ),
        ),
        containsPair('image-path', 'file:///tmp/avatar%201.png'),
        reason: 'GNOME Shell shows only image hints once the app resolves',
      );
    });

    test('labels the click action in the app language', () {
      expect(
        linuxNotificationDetailsFor(
          AppBuildEnvironment.stable,
          l10n: _GermanL10n(),
        )?.defaultActionName,
        'Öffnen',
        reason: 'the plugin otherwise sends its initialization label',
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
          linuxNotificationDetailsFor(
            AppBuildEnvironment.canary,
            l10n: testL10n,
          ),
          isNull,
          reason: '$platform notifications must not change',
        );
      }
    });
  });
}
