import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'web_view_sandbox_provider.g.dart';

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

/// Whether the Linux web view can start inside WebKit's bubblewrap sandbox.
/// WebKit aborts the app when bwrap cannot start the web process, and runs it
/// unsandboxed in containers where bwrap fails, so when this is false the
/// caller uses the system browser instead. Always true on other platforms.
@Riverpod(keepAlive: true)
Future<bool> webViewSandboxAvailable(Ref ref) async {
  if (defaultTargetPlatform != TargetPlatform.linux) {
    return true;
  }
  final WebKitSandboxStatus status = await probeWebKitSandbox(
    run: Process.run,
    exists: (String path) async => File(path).existsSync(),
    environment: Platform.environment,
  );
  talker.info('[WebView] Sandbox probe: ${status.name}');
  return status == WebKitSandboxStatus.available;
}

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
  if (!await exists(_bwrapExecutable) || !await exists(_dbusProxyExecutable)) {
    return WebKitSandboxStatus.missingExecutable;
  }
  try {
    // WebKit's own bwrap check, isInsideUnsupportedContainer() in
    // Source/WTF/wtf/glib/Sandbox.cpp (wpewebkit-2.54.3), with the user
    // namespace required: Ubuntu 24.04 lets bwrap create it but denies the
    // uid map, which is where WebKit's sandbox launch fails there.
    final ProcessResult result = await run(_bwrapExecutable, const <String>[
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
    ]).timeout(const Duration(seconds: 5));
    return result.exitCode == 0
        ? WebKitSandboxStatus.available
        : WebKitSandboxStatus.probeFailed;
  } on ProcessException {
    return WebKitSandboxStatus.probeFailed;
  } on TimeoutException {
    return WebKitSandboxStatus.probeFailed;
  }
}
