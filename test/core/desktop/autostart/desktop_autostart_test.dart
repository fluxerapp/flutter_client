import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/autostart/desktop_autostart.dart';

void main() {
  group('linuxAutostartEntryPath', () {
    test('names the entry after the channel id', () {
      expect(
        linuxAutostartEntryPath(
          environment: const <String, String>{
            'HOME': '/home/u',
            'XDG_CONFIG_HOME': '/home/u/.xdg',
          },
          applicationId: 'com.fluxer.oxygen.canary',
        ),
        '/home/u/.xdg/autostart/com.fluxer.oxygen.canary.desktop',
        reason: 'canary and stable each own their autostart entry',
      );
    });

    test('falls back to the config directory in home', () {
      expect(
        linuxAutostartEntryPath(
          environment: const <String, String>{'HOME': '/home/u'},
          applicationId: 'com.fluxer.oxygen',
        ),
        '/home/u/.config/autostart/com.fluxer.oxygen.desktop',
        reason: 'XDG_CONFIG_HOME defaults to ~/.config',
      );
    });

    test('has no path without a home', () {
      expect(
        linuxAutostartEntryPath(
          environment: const <String, String>{},
          applicationId: 'com.fluxer.oxygen',
        ),
        isNull,
        reason: 'a relative path would land in the working directory',
      );
    });

    test('ignores a relative XDG_CONFIG_HOME', () {
      expect(
        linuxAutostartEntryPath(
          environment: const <String, String>{
            'HOME': '/home/u',
            'XDG_CONFIG_HOME': 'rel',
          },
          applicationId: 'com.fluxer.oxygen',
        ),
        '/home/u/.config/autostart/com.fluxer.oxygen.desktop',
        reason: 'the XDG spec says to ignore relative values',
      );
    });

    test('has no path with only a relative XDG_CONFIG_HOME', () {
      expect(
        linuxAutostartEntryPath(
          environment: const <String, String>{'XDG_CONFIG_HOME': 'rel'},
          applicationId: 'com.fluxer.oxygen',
        ),
        isNull,
        reason: 'neither value names an absolute directory',
      );
    });

    test('uses an absolute XDG_CONFIG_HOME without a home', () {
      expect(
        linuxAutostartEntryPath(
          environment: const <String, String>{'XDG_CONFIG_HOME': '/srv/cfg'},
          applicationId: 'com.fluxer.oxygen',
        ),
        '/srv/cfg/autostart/com.fluxer.oxygen.desktop',
        reason: 'the spec needs HOME only for the default',
      );
    });
  });

  test('starts the channel at login under its window class', () {
    expect(
      linuxAutostartEntry(
        executable: '/opt/fluxer/fluxer_oxygen',
        applicationId: 'com.fluxer.oxygen.canary',
        name: 'Fluxer Oxygen Canary',
      ),
      '[Desktop Entry]\n'
      'Type=Application\n'
      'Name=Fluxer Oxygen Canary\n'
      'Exec="/opt/fluxer/fluxer_oxygen" --autostart\n'
      'TryExec=/opt/fluxer/fluxer_oxygen\n'
      'Terminal=false\n'
      'Categories=Network;InstantMessaging;\n'
      'StartupWMClass=com.fluxer.oxygen.canary\n'
      'X-GNOME-Autostart-enabled=true\n'
      'StartupNotify=false\n',
      reason: 'StartupWMClass is the Wayland app id the runner sets',
    );
  });
}
