import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_relaunch.dart';

void main() {
  group('desktopRelaunchCommand', () {
    test('tells the linux runner to wait for this instance to exit', () {
      final ({String executable, List<String> arguments}) command =
          desktopRelaunchCommand(
            operatingSystem: 'linux',
            resolvedExecutable: '/opt/fluxer/fluxer_oxygen',
            environment: const <String, String>{},
          );

      expect(
        command.executable,
        '/opt/fluxer/fluxer_oxygen',
        reason: 'a plain bundle relaunches its own binary',
      );
      expect(
        command.arguments,
        <String>['--relaunch'],
        reason:
            'without the flag the new process hands off to the old '
            'instance and exits',
      );
    });

    test('relaunches the appimage instead of its mounted binary', () {
      final ({String executable, List<String> arguments}) command =
          desktopRelaunchCommand(
            operatingSystem: 'linux',
            resolvedExecutable: '/tmp/.mount_fluxerAbc/fluxer_oxygen',
            environment: const <String, String>{
              'APPIMAGE': '/home/user/Fluxer.AppImage',
              'APPDIR': '/tmp/.mount_fluxerAbc',
            },
          );

      expect(
        command.executable,
        '/home/user/Fluxer.AppImage',
        reason: 'the mount is gone once the old instance exits',
      );
    });

    test('ignores an appimage inherited without a mount', () {
      final ({String executable, List<String> arguments}) command =
          desktopRelaunchCommand(
            operatingSystem: 'linux',
            resolvedExecutable: '/opt/fluxer/fluxer_oxygen',
            environment: const <String, String>{
              'APPIMAGE': '/home/user/Apps/Editor.AppImage',
            },
          );

      expect(
        command.executable,
        '/opt/fluxer/fluxer_oxygen',
        reason: 'a parent appimage leaks APPIMAGE into every child',
      );
    });

    test('ignores an appimage whose mount does not hold this binary', () {
      final ({String executable, List<String> arguments}) command =
          desktopRelaunchCommand(
            operatingSystem: 'linux',
            resolvedExecutable: '/opt/fluxer/fluxer_oxygen',
            environment: const <String, String>{
              'APPIMAGE': '/home/user/Apps/Editor.AppImage',
              'APPDIR': '/tmp/.mount_EditorXyz',
            },
          );

      expect(
        command.executable,
        '/opt/fluxer/fluxer_oxygen',
        reason: 'the inherited mount belongs to the parent appimage',
      );
    });

    test('relaunches its own binary when APPIMAGE is empty', () {
      final ({String executable, List<String> arguments}) command =
          desktopRelaunchCommand(
            operatingSystem: 'linux',
            resolvedExecutable: '/opt/fluxer/fluxer_oxygen',
            environment: const <String, String>{'APPIMAGE': ''},
          );

      expect(
        command.executable,
        '/opt/fluxer/fluxer_oxygen',
        reason: 'an empty executable path cannot be started',
      );
    });

    test('opens a new instance of the macos bundle', () {
      final ({String executable, List<String> arguments}) command =
          desktopRelaunchCommand(
            operatingSystem: 'macos',
            resolvedExecutable:
                '/Applications/Fluxer.app/Contents/MacOS/Fluxer',
            environment: const <String, String>{},
          );

      expect(
        command.executable,
        '/usr/bin/open',
        reason: 'macos relaunches through launch services',
      );
      expect(command.arguments, <String>[
        '-n',
        '/Applications/Fluxer.app',
      ], reason: 'macos opens a new instance of the bundle, not the binary');
    });

    test('starts the windows executable without arguments', () {
      final ({String executable, List<String> arguments}) command =
          desktopRelaunchCommand(
            operatingSystem: 'windows',
            resolvedExecutable: r'C:\Fluxer\fluxer_oxygen.exe',
            environment: const <String, String>{},
          );

      expect(
        command.executable,
        r'C:\Fluxer\fluxer_oxygen.exe',
        reason: 'windows relaunches its own binary',
      );
      expect(
        command.arguments,
        isEmpty,
        reason: 'the windows runner does not know the relaunch flag',
      );
    });
  });
}
