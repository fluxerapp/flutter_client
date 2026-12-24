import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/autostart/autostart.dart';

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

  group('Flatpak Background portal helpers', () {
    test('builds RequestBackground options with commandline only when enabled', () {
      final Map<String, DBusValue> enableOpts = flatpakBackgroundRequestOptions(
        enabled: true,
        handleToken: 'tok_1',
        reason: 'Start automatically',
      );
      expect((enableOpts['autostart']! as DBusBoolean).value, isTrue);
      expect((enableOpts['background']! as DBusBoolean).value, isTrue);
      expect(
        enableOpts['commandline']!.asStringArray().toList(),
        const <String>['fluxer_oxygen', kDesktopAutostartLaunchArg],
      );

      final Map<String, DBusValue> disableOpts =
          flatpakBackgroundRequestOptions(
            enabled: false,
            handleToken: 'tok_2',
            reason: 'Stop autostart',
          );
      expect((disableOpts['autostart']! as DBusBoolean).value, isFalse);
      expect(disableOpts.containsKey('commandline'), isFalse);
    });

    test('parses portal Response autostart result and ignores rejections', () {
      expect(
        parseFlatpakBackgroundResponse(<DBusValue>[
          const DBusUint32(0),
          DBusDict.stringVariant(const <String, DBusValue>{
            'autostart': DBusBoolean(true),
            'background': DBusBoolean(true),
          }),
        ]),
        isTrue,
      );
      expect(
        parseFlatpakBackgroundResponse(<DBusValue>[
          const DBusUint32(0),
          DBusDict.stringVariant(const <String, DBusValue>{
            'autostart': DBusBoolean(false),
          }),
        ]),
        isFalse,
      );
      expect(
        parseFlatpakBackgroundResponse(<DBusValue>[
          const DBusUint32(1),
          DBusDict.stringVariant(const <String, DBusValue>{
            'autostart': DBusBoolean(true),
          }),
        ]),
        isNull,
      );
    });

    test('resolves Flatpak state file inside XDG_CONFIG_HOME', () {
      expect(
        flatpakAutostartStatePath(
          environment: const <String, String>{
            'XDG_CONFIG_HOME': '/home/u/.var/app/com.fluxer.oxygen.custom/config',
          },
        ),
        '/home/u/.var/app/com.fluxer.oxygen.custom/config/flatpak-autostart-enabled',
      );
    });
  });
}
