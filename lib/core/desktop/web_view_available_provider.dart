import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'web_view_available_provider.g.dart';

typedef ProcessRunner =
    Future<ProcessResult> Function(String executable, List<String> arguments);

enum WebKitSandboxStatus {
  available,
  disabledByEnvironment,
  missingExecutable,
  probeFailed,
}

// BWRAP_EXECUTABLE and DBUS_PROXY_EXECUTABLE of the bundled WPE WebKit build.
const String _bwrapExecutable = '/usr/bin/bwrap';
const String _dbusProxyExecutable = '/usr/bin/xdg-dbus-proxy';

/// Whether the embedded web view can run. On Linux it needs WebKit's sandbox,
/// bubblewrap or, inside Flatpak, flatpak-spawn: WebKit aborts the app when
/// bwrap cannot start the web process, and runs it unsandboxed where its own
/// sandbox check fails. On Windows it needs the WebView2 Runtime. When this
/// is false the caller uses the system browser instead. Always true on other
/// platforms.
@Riverpod(keepAlive: true)
Future<bool> webViewAvailable(Ref ref) async {
  switch (defaultTargetPlatform) {
    case TargetPlatform.linux:
      final WebKitSandboxStatus status = await probeWebKitSandbox(
        run: Process.run,
        exists: (String path) async => File(path).existsSync(),
        environment: Platform.environment,
      );
      talker.info('[WebView] Sandbox probe: ${status.name}');
      return status == WebKitSandboxStatus.available;
    case TargetPlatform.windows:
      final String? version = await ref.read(
        webView2RuntimeVersionProvider.future,
      );
      talker.info('[WebView] WebView2 Runtime: ${version ?? 'missing'}');
      return version != null;
    case TargetPlatform.android:
    case TargetPlatform.fuchsia:
    case TargetPlatform.iOS:
    case TargetPlatform.macOS:
      return true;
  }
}

/// The installed WebView2 Runtime version on Windows, or null without one.
@Riverpod(keepAlive: true)
Future<String?> webView2RuntimeVersion(Ref ref) =>
    WebViewEnvironment.getAvailableVersion();

Future<WebKitSandboxStatus> probeWebKitSandbox({
  required ProcessRunner run,
  required Future<bool> Function(String path) exists,
  required Map<String, String> environment,
}) async {
  final String? disabled =
      environment['WEBKIT_DISABLE_SANDBOX_THIS_IS_DANGEROUS'];
  if (disabled != null && disabled != '0') {
    return WebKitSandboxStatus.disabledByEnvironment;
  }
  if (await exists('/.flatpak-info')) {
    // WebKit's own check, isFlatpakSpawnUsable() in
    // Source/WebKit/UIProcess/Launcher/glib/ProcessLauncherGLib.cpp
    // (wpewebkit-2.54.3). Inside Flatpak WebKit sandboxes the web process
    // with flatpak-spawn instead of bwrap, which cannot nest there.
    return await _runSandboxCheck(run, 'flatpak-spawn', const <String>[
      '--sandbox',
      '--directory=/',
      '--sandbox-expose-path-ro-try=/this_path_doesnt_exist',
      'echo',
    ], notStarted: WebKitSandboxStatus.missingExecutable);
  }
  if (!await exists(_bwrapExecutable) || !await exists(_dbusProxyExecutable)) {
    return WebKitSandboxStatus.missingExecutable;
  }
  // WebKit's own bwrap check, isInsideUnsupportedContainer() in
  // Source/WTF/wtf/glib/Sandbox.cpp (wpewebkit-2.54.3), with the user
  // namespace required: Ubuntu 24.04 lets bwrap create it but denies the
  // uid map, which is where WebKit's sandbox launch fails there.
  return await _runSandboxCheck(run, _bwrapExecutable, const <String>[
    '--unshare-user',
    '--ro-bind',
    '/',
    '/',
    '--proc',
    '/proc',
    '--dev',
    '/dev',
    '--unshare-all',
    'true',
  ], notStarted: WebKitSandboxStatus.probeFailed);
}

Future<WebKitSandboxStatus> _runSandboxCheck(
  ProcessRunner run,
  String executable,
  List<String> arguments, {
  required WebKitSandboxStatus notStarted,
}) async {
  try {
    final ProcessResult result = await run(
      executable,
      arguments,
    ).timeout(const Duration(seconds: 5));
    return result.exitCode == 0
        ? WebKitSandboxStatus.available
        : WebKitSandboxStatus.probeFailed;
  } on ProcessException {
    return notStarted;
  } on TimeoutException {
    return WebKitSandboxStatus.probeFailed;
  }
}
