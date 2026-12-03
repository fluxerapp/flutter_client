import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/desktop/linux/linux_desktop_integration.dart';
import 'package:fluxer_app/core/desktop/windows/windows_app_identity.dart';
import 'package:fluxer_app/core/desktop/windows/windows_registry.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:path/path.dart' as p;

const String kDesktopAutostartLaunchArg = '--autostart';
const String _kWindowsRunKey = r'Software\Microsoft\Windows\CurrentVersion\Run';
const MethodChannel _macPlatformChannel = MethodChannel(
  'fluxer_app/desktop_platform',
);

@visibleForTesting
String? linuxAutostartEntryPath({
  required Map<String, String> environment,
  required String applicationId,
}) {
  final String? configHome = linuxXdgDirectory(environment, 'XDG_CONFIG_HOME', [
    '.config',
  ]);
  return configHome == null
      ? null
      : p.join(configHome, 'autostart', '$applicationId.desktop');
}

@visibleForTesting
String linuxAutostartEntry({
  required String executable,
  required String applicationId,
  required String name,
}) => <String>[
  '[Desktop Entry]',
  'Type=Application',
  'Name=$name',
  'Exec=${desktopEntryExecArgument(executable)} $kDesktopAutostartLaunchArg',
  'TryExec=${desktopEntryString(executable)}',
  'Terminal=false',
  'Categories=Network;InstantMessaging;',
  'StartupWMClass=$applicationId',
  'X-GNOME-Autostart-enabled=true',
  'StartupNotify=false',
  '',
].join('\n');

final class DesktopAutostart {
  const DesktopAutostart._();

  static bool _launchedAtLogin = false;

  static bool get launchedAtLogin => _launchedAtLogin;

  static Future<void> resolveLaunch(List<String> args) async {
    if (args.contains(kDesktopAutostartLaunchArg)) {
      _launchedAtLogin = true;
      return;
    }
    if (Platform.isMacOS) {
      try {
        _launchedAtLogin =
            await _macPlatformChannel.invokeMethod<bool>(
              'wasLaunchedAtLogin',
            ) ??
            false;
      } on Object {
        _launchedAtLogin = false;
      }
    }
  }

  static bool get isSupported {
    if (Platform.isLinux) {
      return !linuxDesktopIsSandboxed(Platform.environment) &&
          _linuxEntryPath() != null;
    }
    return Platform.isMacOS || Platform.isWindows;
  }

  static Future<bool> isEnabled() async {
    try {
      if (Platform.isMacOS) {
        return await _macPlatformChannel.invokeMethod<bool>(
              'autostartIsEnabled',
            ) ??
            false;
      }
      if (Platform.isWindows) {
        return readCurrentUserRegistryString(
              _kWindowsRunKey,
              windowsAppUserModelId(),
            )?.contains(Platform.resolvedExecutable) ??
            false;
      }
      if (Platform.isLinux) {
        final String? path = _linuxEntryPath();
        return path != null && File(path).existsSync();
      }
    } on Object catch (error, stackTrace) {
      talker.warning('[Autostart] Status check failed', error, stackTrace);
    }
    return false;
  }

  static Future<bool> setEnabled({required bool enabled}) async {
    try {
      if (Platform.isMacOS) {
        await _macPlatformChannel.invokeMethod<void>(
          'autostartSetEnabled',
          <String, Object?>{'enabled': enabled},
        );
      } else if (Platform.isWindows) {
        _setWindows(enabled: enabled);
      } else if (Platform.isLinux) {
        await _setLinux(enabled: enabled);
      }
    } on Object catch (error, stackTrace) {
      talker.warning('[Autostart] Update failed', error, stackTrace);
    }
    return await isEnabled();
  }

  static void _setWindows({required bool enabled}) {
    if (enabled) {
      writeCurrentUserRegistryString(
        _kWindowsRunKey,
        windowsAppUserModelId(),
        '"${Platform.resolvedExecutable}" $kDesktopAutostartLaunchArg',
      );
    } else {
      deleteCurrentUserRegistryValue(_kWindowsRunKey, windowsAppUserModelId());
    }
  }

  static String? _linuxEntryPath() => linuxAutostartEntryPath(
    environment: Platform.environment,
    applicationId: linuxApplicationId(),
  );

  static Future<void> _setLinux({required bool enabled}) async {
    final String? path = _linuxEntryPath();
    if (path == null) {
      return;
    }
    final File entry = File(path);
    if (!enabled) {
      if (entry.existsSync()) {
        await entry.delete();
      }
      return;
    }
    final String executable = linuxLaunchExecutable(
      environment: Platform.environment,
      resolvedExecutable: Platform.resolvedExecutable,
    );
    await writeFileAtomically(
      entry,
      utf8.encode(
        linuxAutostartEntry(
          executable: executable,
          applicationId: linuxApplicationId(),
          name: AppBuildConfig.environment.desktopDisplayName,
        ),
      ),
    );
  }
}
