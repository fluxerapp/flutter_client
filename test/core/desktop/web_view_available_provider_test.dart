import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/web_view_available_provider.dart';

class _RecordingRunner {
  _RecordingRunner(this.exitCode);

  final int exitCode;
  final List<List<String>> calls = <List<String>>[];

  Future<ProcessResult> call(String executable, List<String> arguments) async {
    calls.add(<String>[executable, ...arguments]);
    return ProcessResult(1, exitCode, '', '');
  }
}

class _MissingExecutableRunner {
  Future<ProcessResult> call(String executable, List<String> arguments) =>
      throw ProcessException(executable, arguments, 'No such file', 2);
}

Future<bool> Function(String) _existing(Set<String> paths) =>
    (String path) async => paths.contains(path);

const Set<String> _bothExecutables = <String>{
  '/usr/bin/bwrap',
  '/usr/bin/xdg-dbus-proxy',
};

const Set<String> _flatpakWithBwrap = <String>{
  '/.flatpak-info',
  '/usr/bin/bwrap',
  '/usr/bin/xdg-dbus-proxy',
};

void main() {
  group('probeWebKitSandbox', () {
    test(
      'reports available when bwrap passes the check WebKit runs itself',
      () async {
        final _RecordingRunner runner = _RecordingRunner(0);

        final WebKitSandboxStatus status = await probeWebKitSandbox(
          run: runner.call,
          exists: _existing(_bothExecutables),
          environment: const <String, String>{},
        );

        expect(status, WebKitSandboxStatus.available);
        expect(
          runner.calls,
          <List<String>>[
            <String>[
              '/usr/bin/bwrap',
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
            ],
          ],
          reason:
              'WebKit Sandbox.cpp check plus the uid map Ubuntu 24.04 denies',
        );
      },
    );

    test('reports a missing executable when bwrap is not installed', () async {
      final _RecordingRunner runner = _RecordingRunner(0);

      final WebKitSandboxStatus status = await probeWebKitSandbox(
        run: runner.call,
        exists: _existing(<String>{'/usr/bin/xdg-dbus-proxy'}),
        environment: const <String, String>{},
      );

      expect(status, WebKitSandboxStatus.missingExecutable);
      expect(runner.calls, isEmpty);
    });

    test(
      'reports a missing executable when xdg-dbus-proxy is not installed',
      () async {
        final WebKitSandboxStatus status = await probeWebKitSandbox(
          run: _RecordingRunner(0).call,
          exists: _existing(<String>{'/usr/bin/bwrap'}),
          environment: const <String, String>{},
        );

        expect(
          status,
          WebKitSandboxStatus.missingExecutable,
          reason: 'WebKit aborts when it cannot launch its D-Bus proxy',
        );
      },
    );

    test(
      'reports a failed probe when bwrap cannot create namespaces',
      () async {
        final WebKitSandboxStatus status = await probeWebKitSandbox(
          run: _RecordingRunner(1).call,
          exists: _existing(_bothExecutables),
          environment: const <String, String>{},
        );

        expect(status, WebKitSandboxStatus.probeFailed);
      },
    );

    test(
      'reports disabled when the environment would run WebKit unsandboxed',
      () async {
        final WebKitSandboxStatus status = await probeWebKitSandbox(
          run: _RecordingRunner(0).call,
          exists: _existing(_bothExecutables),
          environment: const <String, String>{
            'WEBKIT_DISABLE_SANDBOX_THIS_IS_DANGEROUS': '1',
          },
        );

        expect(status, WebKitSandboxStatus.disabledByEnvironment);
      },
    );

    test('reports available inside Flatpak when flatpak-spawn passes the check '
        'WebKit runs itself', () async {
      final _RecordingRunner runner = _RecordingRunner(0);

      final WebKitSandboxStatus status = await probeWebKitSandbox(
        run: runner.call,
        exists: _existing(_flatpakWithBwrap),
        environment: const <String, String>{},
      );

      expect(
        status,
        WebKitSandboxStatus.available,
        reason: 'WebKit sandboxes its web process through flatpak-spawn',
      );
      expect(runner.calls, <List<String>>[
        <String>[
          'flatpak-spawn',
          '--sandbox',
          '--directory=/',
          '--sandbox-expose-path-ro-try=/this_path_doesnt_exist',
          'echo',
        ],
      ], reason: 'isFlatpakSpawnUsable() in ProcessLauncherGLib.cpp');
    });

    test(
      'reports a failed probe inside Flatpak when flatpak-spawn fails',
      () async {
        final WebKitSandboxStatus status = await probeWebKitSandbox(
          run: _RecordingRunner(1).call,
          exists: _existing(_flatpakWithBwrap),
          environment: const <String, String>{},
        );

        expect(
          status,
          WebKitSandboxStatus.probeFailed,
          reason: 'WebKit then runs its web process unsandboxed',
        );
      },
    );

    test(
      'reports a missing executable inside Flatpak without flatpak-spawn',
      () async {
        final WebKitSandboxStatus status = await probeWebKitSandbox(
          run: _MissingExecutableRunner().call,
          exists: _existing(_flatpakWithBwrap),
          environment: const <String, String>{},
        );

        expect(
          status,
          WebKitSandboxStatus.missingExecutable,
          reason: 'a ProcessException means flatpak-spawn could not start',
        );
      },
    );

    test('does not run the bwrap check inside Flatpak', () async {
      final _RecordingRunner runner = _RecordingRunner(0);

      await probeWebKitSandbox(
        run: runner.call,
        exists: _existing(_flatpakWithBwrap),
        environment: const <String, String>{},
      );

      expect(
        runner.calls.map((List<String> call) => call.first),
        isNot(contains('/usr/bin/bwrap')),
        reason: 'nested bwrap always fails inside the Flatpak sandbox',
      );
    });
  });
}
