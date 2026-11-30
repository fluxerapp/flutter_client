import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/desktop/linux/linux_desktop_integration.dart';
import 'package:fluxer_app/core/talker.dart';

bool _relaunching = false;

// linux/runner/my_application.cc consumes it and waits for this instance to
// exit instead of handing off to it.
const String _kLinuxRelaunchArg = '--relaunch';

@visibleForTesting
({String executable, List<String> arguments}) desktopRelaunchCommand({
  required String operatingSystem,
  required String resolvedExecutable,
  required Map<String, String> environment,
}) {
  return switch (operatingSystem) {
    'macos' => (
      executable: '/usr/bin/open',
      arguments: <String>[
        '-n',
        File(resolvedExecutable).parent.parent.parent.path,
      ],
    ),
    'linux' => (
      executable: linuxLaunchExecutable(
        environment: environment,
        resolvedExecutable: resolvedExecutable,
      ),
      arguments: const <String>[_kLinuxRelaunchArg],
    ),
    _ => (executable: resolvedExecutable, arguments: const <String>[]),
  };
}

Future<bool> _startDesktopAppInstance() async {
  try {
    final ({String executable, List<String> arguments}) command =
        desktopRelaunchCommand(
          operatingSystem: Platform.operatingSystem,
          resolvedExecutable: Platform.resolvedExecutable,
          environment: Platform.environment,
        );
    await Process.start(
      command.executable,
      command.arguments,
      mode: ProcessStartMode.detached,
    );
    return true;
  } on Object catch (error, stackTrace) {
    talker.warning('[Desktop] Failed to relaunch', error, stackTrace);
    return false;
  }
}

Future<void> relaunchDesktopApp({required void Function() quit}) async {
  if (_relaunching) {
    return;
  }
  _relaunching = true;
  if (!await _startDesktopAppInstance()) {
    _relaunching = false;
    return;
  }
  quit();
}
