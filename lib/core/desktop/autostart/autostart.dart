import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/desktop/linux/desktop_integration.dart';
import 'package:fluxer_app/core/desktop/windows/app_identity.dart';
import 'package:fluxer_app/core/desktop/windows/windows_registry.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:path/path.dart' as p;

const String kDesktopAutostartLaunchArg = '--autostart';
const String _kWindowsRunKey = r'Software\Microsoft\Windows\CurrentVersion\Run';
const String _kPortalBusName = 'org.freedesktop.portal.Desktop';
const String _kPortalBackgroundInterface = 'org.freedesktop.portal.Background';
const String _kPortalRequestInterface = 'org.freedesktop.portal.Request';
const Duration _kPortalBackgroundTimeout = Duration(seconds: 30);
const MethodChannel _macPlatformChannel = MethodChannel(
  'fluxer_app/desktop_platform',
);

@visibleForTesting
String? flatpakAutostartStatePath({
  required Map<String, String> environment,
}) {
  final String? configHome = linuxXdgDirectory(environment, 'XDG_CONFIG_HOME', [
    '.config',
  ]);
  return configHome == null
      ? null
      : p.join(configHome, 'flatpak-autostart-enabled');
}

@visibleForTesting
Map<String, DBusValue> flatpakBackgroundRequestOptions({
  required bool enabled,
  required String handleToken,
  required String reason,
}) => <String, DBusValue>{
  'handle_token': DBusString(handleToken),
  'reason': DBusString(reason),
  'autostart': DBusBoolean(enabled),
  'background': DBusBoolean(enabled),
  'dbus-activatable': const DBusBoolean(false),
  if (enabled)
    'commandline': DBusArray.string(const <String>[
      'fluxer_oxygen',
      kDesktopAutostartLaunchArg,
    ]),
};

@visibleForTesting
bool? parseFlatpakBackgroundResponse(List<DBusValue> values) {
  if (values.length < 2) {
    return null;
  }
  final DBusValue code = values[0];
  if (code is! DBusUint32 || code.value != 0) {
    return null;
  }
  final Map<String, DBusValue> results = values[1].asStringVariantDict();
  final DBusValue? autostart = results['autostart'];
  return autostart is DBusBoolean ? autostart.value : null;
}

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

  static bool get _isFlatpak =>
      Platform.isLinux &&
      (Platform.environment['FLATPAK_ID']?.isNotEmpty ?? false);

  static bool get isSupported {
    if (Platform.isLinux) {
      return (_isFlatpak && _flatpakStatePath() != null) ||
          (!linuxDesktopIsSandboxed(Platform.environment) &&
              _linuxEntryPath() != null);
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
        if (_isFlatpak) {
          return _readFlatpakState();
        }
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

  static String? _flatpakStatePath() =>
      flatpakAutostartStatePath(environment: Platform.environment);

  // shortcut: org.freedesktop.portal.Background has no status query API, so we
  // cache the last portal-granted state locally; upgrade if the portal adds one.
  static bool _readFlatpakState() {
    final String? path = _flatpakStatePath();
    if (path == null) {
      return false;
    }
    final File file = File(path);
    return file.existsSync() && file.readAsStringSync().trim() == '1';
  }

  static Future<void> _writeFlatpakState({required bool enabled}) async {
    final String? path = _flatpakStatePath();
    if (path == null) {
      return;
    }
    await writeFileAtomically(File(path), utf8.encode(enabled ? '1\n' : '0\n'));
  }

  static Future<void> _setFlatpak({required bool enabled}) async {
    final DBusClient client = DBusClient.session();
    final Map<DBusObjectPath, List<DBusValue>> early =
        <DBusObjectPath, List<DBusValue>>{};
    DBusObjectPath? activePath;
    final Completer<List<DBusValue>> responseCompleter =
        Completer<List<DBusValue>>();
    final StreamSubscription<DBusSignal> sub = DBusSignalStream(
      client,
      sender: _kPortalBusName,
      interface: _kPortalRequestInterface,
      name: 'Response',
    ).listen((DBusSignal signal) {
      if (responseCompleter.isCompleted) {
        return;
      }
      if (activePath == null) {
        early[signal.path] = signal.values;
      } else if (signal.path == activePath) {
        responseCompleter.complete(signal.values);
      }
    });

    try {
      final String token =
          'fluxer_autostart_${DateTime.now().microsecondsSinceEpoch}';
      final DBusRemoteObject portal = DBusRemoteObject(
        client,
        name: _kPortalBusName,
        path: DBusObjectPath('/org/freedesktop/portal/desktop'),
      );
      final DBusMethodSuccessResponse reply = await portal
          .callMethod(
            _kPortalBackgroundInterface,
            'RequestBackground',
            <DBusValue>[
              const DBusString(''),
              DBusDict.stringVariant(
                flatpakBackgroundRequestOptions(
                  enabled: enabled,
                  handleToken: token,
                  reason:
                      'Start ${AppBuildConfig.environment.desktopDisplayName} automatically at login',
                ),
              ),
            ],
            replySignature: DBusSignature('o'),
          )
          .timeout(_kPortalBackgroundTimeout);
      if (reply.values.isEmpty) {
        return;
      }
      final DBusObjectPath handlePath = reply.values.first.asObjectPath();
      activePath = handlePath;
      if (early[handlePath] case final List<DBusValue> cached) {
        if (!responseCompleter.isCompleted) {
          responseCompleter.complete(cached);
        }
      }
      final List<DBusValue> values = await responseCompleter.future.timeout(
        _kPortalBackgroundTimeout,
      );
      final bool? granted = parseFlatpakBackgroundResponse(values);
      if (granted != null) {
        await _writeFlatpakState(enabled: granted);
      }
    } finally {
      await sub.cancel().catchError((_) {});
      await client.close().catchError((_) {});
    }
  }

  static String? _linuxEntryPath() => linuxAutostartEntryPath(
    environment: Platform.environment,
    applicationId: linuxApplicationId(),
  );

  static Future<void> _setLinux({required bool enabled}) async {
    if (_isFlatpak) {
      await _setFlatpak(enabled: enabled);
      return;
    }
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
