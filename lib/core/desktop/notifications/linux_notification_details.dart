import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// ignore: implementation_imports, depend_on_referenced_packages -- customHints is public, its type is not exported
import 'package:flutter_local_notifications_linux/src/model/hint.dart'
    show LinuxHintStringValue, LinuxNotificationCustomHint;
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/linux/linux_desktop_integration.dart';
import 'package:fluxer_app/core/desktop/windows/windows_app_identity.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// Linux details naming this build's channel, null on other platforms.
LinuxNotificationDetails? linuxNotificationDetails({
  required FluxerLocalizations l10n,
  LinuxNotificationCategory? category,
  bool suppressSound = false,
  String? imagePath,
}) => linuxNotificationDetailsFor(
  AppBuildConfig.environment,
  l10n: l10n,
  category: category,
  suppressSound: suppressSound,
  imagePath: imagePath,
);

@visibleForTesting
LinuxNotificationDetails? linuxNotificationDetailsFor(
  AppBuildEnvironment environment, {
  required FluxerLocalizations l10n,
  LinuxNotificationCategory? category,
  bool suppressSound = false,
  String? imagePath,
}) {
  if (defaultTargetPlatform != TargetPlatform.linux) {
    return null;
  }
  return LinuxNotificationDetails(
    defaultActionName: l10n.notificationOpenAction,
    category: category,
    urgency: LinuxNotificationUrgency.normal,
    suppressSound: suppressSound,
    customHints: <LinuxNotificationCustomHint>[
      LinuxNotificationCustomHint(
        name: 'desktop-entry',
        value: LinuxHintStringValue(linuxApplicationIdFor(environment)),
      ),
      // Plasma shows app_name, which the plugin fixes to the pubspec name.
      LinuxNotificationCustomHint(
        name: 'x-kde-display-appname',
        value: LinuxHintStringValue(windowsAppDisplayNameFor(environment)),
      ),
      // GNOME Shell ignores app_icon once desktop-entry resolves the app.
      if (imagePath != null)
        LinuxNotificationCustomHint(
          name: 'image-path',
          value: LinuxHintStringValue(Uri.file(imagePath).toString()),
        ),
    ],
  );
}
