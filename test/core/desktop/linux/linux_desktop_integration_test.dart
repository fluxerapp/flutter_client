import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/linux/linux_desktop_integration.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:path/path.dart' as p;

final String _bundledEntry = File(
  'linux/runner/resources/com.fluxer.oxygen.desktop',
).readAsStringSync();
final File _icon = File('linux/runner/resources/app_icon.png');

String _expectedEntry(String exec, String tryExec) =>
    '''
[Desktop Entry]
Type=Application
Name=Fluxer Oxygen
GenericName=Chat
Comment=Chat with friends and communities on Fluxer
Exec=$exec %u
TryExec=$tryExec
X-Fluxer-Portable=true
Icon=com.fluxer.oxygen
Terminal=false
Categories=Network;InstantMessaging;Chat;
MimeType=x-scheme-handler/fluxer;
StartupWMClass=com.fluxer.oxygen
StartupNotify=true
''';

final class _Home {
  _Home() : root = Directory.systemTemp.createTempSync('oxygen_integration');

  final Directory root;

  String path(String relative) => p.join(root.path, relative);

  File get entry => File(path('data/applications/com.fluxer.oxygen.desktop'));

  Map<String, String> environment([Map<String, String> extra = const {}]) =>
      <String, String>{
        'HOME': path('home'),
        'XDG_DATA_HOME': path('data'),
        'XDG_CONFIG_HOME': path('config'),
        'XDG_DATA_DIRS': path('system'),
        'PATH': path('bin'),
        ...extra,
      };

  Future<List<String>> integrate({
    String executable = '/opt/fluxer/fluxer_oxygen',
    Map<String, String> extra = const {},
  }) => integrateLinuxDesktop(
    environment: environment(extra),
    resolvedExecutable: executable,
    bundledDesktopEntry: _bundledEntry,
    icon: _icon,
  );

  List<String> files() => root.existsSync()
      ? root
            .listSync(recursive: true)
            .whereType<File>()
            .map((File file) => p.relative(file.path, from: root.path))
            .toList()
      : const <String>[];
}

void main() {
  late _Home home;

  setUp(() {
    talker.disable();
    addTearDown(talker.enable);
    home = _Home();
    addTearDown(() => home.root.deleteSync(recursive: true));
  });

  group('integrateLinuxDesktop', () {
    test('installs a launcher entry that starts this bundle', () async {
      await home.integrate();

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry(
          '"/opt/fluxer/fluxer_oxygen"',
          '/opt/fluxer/fluxer_oxygen',
        ),
        reason:
            'Exec and TryExec name the running bundle, every other key '
            'comes from the bundled desktop file',
      );
    });

    test('installs the icon into the hicolor size of the png', () async {
      await home.integrate();

      expect(
        File(
          home.path('data/icons/hicolor/512x512/apps/com.fluxer.oxygen.png'),
        ).readAsBytesSync(),
        _icon.readAsBytesSync(),
        reason: 'Icon=com.fluxer.oxygen resolves in the 512x512 directory',
      );
    });

    test('makes the entry the fluxer:// default handler', () async {
      await home.integrate();

      expect(
        File(home.path('config/mimeapps.list')).readAsStringSync(),
        '[Default Applications]\n'
        'x-scheme-handler/fluxer=com.fluxer.oxygen.desktop\n',
        reason: 'xdg-open reads the default from the user mimeapps.list',
      );
    });

    test('keeps a fluxer:// handler the user chose', () async {
      final File mimeapps = File(home.path('config/mimeapps.list'))
        ..createSync(recursive: true)
        ..writeAsStringSync(
          '[Default Applications]\n'
          'text/html=firefox.desktop\n'
          'x-scheme-handler/fluxer=other.desktop\n',
        );

      await home.integrate();

      expect(
        mimeapps.readAsStringSync(),
        '[Default Applications]\n'
        'text/html=firefox.desktop\n'
        'x-scheme-handler/fluxer=other.desktop\n',
        reason: 'an existing default is the user decision',
      );
    });

    test('adds the handler next to existing defaults', () async {
      final File mimeapps = File(home.path('config/mimeapps.list'))
        ..createSync(recursive: true)
        ..writeAsStringSync(
          '[Added Associations]\n'
          'image/png=gimp.desktop;\n'
          '\n'
          '[Default Applications]\n'
          'text/html=firefox.desktop\n',
        );

      await home.integrate();

      expect(
        mimeapps.readAsStringSync(),
        '[Added Associations]\n'
        'image/png=gimp.desktop;\n'
        '\n'
        '[Default Applications]\n'
        'x-scheme-handler/fluxer=com.fluxer.oxygen.desktop\n'
        'text/html=firefox.desktop\n',
        reason: 'the other groups and defaults stay as they were',
      );
    });

    test('quotes and escapes the executable per the spec', () async {
      await home.integrate(executable: r'/opt/My Apps/a"b$c`d\e%f/fluxer');

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry(
          r'"/opt/My Apps/a\\"b\\$c\\`d\\\\e%%f/fluxer"',
          r'/opt/My Apps/a"b$c`d\\e%f/fluxer',
        ),
        reason:
            'Exec escapes quote characters inside double quotes, then string '
            'escapes every backslash, and doubles percent signs',
      );
    });

    test('writes a non-ascii path as utf-8', () async {
      await home.integrate(executable: '/home/josé/Flüxer/fluxer_oxygen');

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry(
          '"/home/josé/Flüxer/fluxer_oxygen"',
          '/home/josé/Flüxer/fluxer_oxygen',
        ),
        reason: 'desktop entries are utf-8',
      );
    });

    test('launches the appimage instead of its mount', () async {
      await home.integrate(
        executable: '/tmp/.mount_fluxer/fluxer_oxygen',
        extra: <String, String>{'APPIMAGE': '/home/u/Fluxer.AppImage'},
      );

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry('"/home/u/Fluxer.AppImage"', '/home/u/Fluxer.AppImage'),
        reason: 'the mount disappears when the appimage exits',
      );
    });

    test('rewrites nothing when the integration is current', () async {
      await home.integrate();
      final DateTime past = DateTime(2020);
      final List<File> written = home
          .files()
          .map((String file) => File(home.path(file)))
          .toList();
      for (final File file in written) {
        file.setLastModifiedSync(past);
      }

      final List<String> changed = await home.integrate();

      expect(changed, isEmpty, reason: 'every file already has its content');
      expect(
        written.map((File file) => file.lastModifiedSync()),
        everyElement(past),
        reason: 'an unchanged file is not written again',
      );
    });

    test('points the entry at a moved bundle', () async {
      await home.integrate();

      await home.integrate(executable: '/home/u/fluxer/fluxer_oxygen');

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry(
          '"/home/u/fluxer/fluxer_oxygen"',
          '/home/u/fluxer/fluxer_oxygen',
        ),
        reason: 'the launcher starts the bundle that ran last',
      );
    });

    test('leaves integration to a system package', () async {
      File(home.path('system/applications/com.fluxer.oxygen.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync(_bundledEntry);

      await home.integrate();

      expect(home.files(), <String>[
        'system/applications/com.fluxer.oxygen.desktop',
      ], reason: 'the package owns the entry, icon and handler');
    });

    test('removes its entry once a system package is installed', () async {
      await home.integrate();
      File(home.path('system/applications/com.fluxer.oxygen.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync(_bundledEntry);

      await home.integrate();

      expect(
        home.entry.existsSync(),
        isFalse,
        reason: 'a user entry would shadow the package entry',
      );
    });

    test('keeps a user entry it did not write', () async {
      home.entry
        ..createSync(recursive: true)
        ..writeAsStringSync(_bundledEntry);
      File(home.path('system/applications/com.fluxer.oxygen.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync(_bundledEntry);

      await home.integrate();

      expect(
        home.entry.readAsStringSync(),
        _bundledEntry,
        reason: 'only entries carrying X-Fluxer-Portable are ours',
      );
    });

    test('leaves integration to flatpak', () async {
      await home.integrate(
        extra: <String, String>{'FLATPAK_ID': 'com.fluxer.oxygen'},
      );

      expect(home.files(), isEmpty, reason: 'flatpak exports its own entry');
    });

    test('completes without update-desktop-database', () async {
      final Map<String, String> environment = home.environment()
        ..remove('PATH');

      await integrateLinuxDesktop(
        environment: environment,
        resolvedExecutable: '/opt/fluxer/fluxer_oxygen',
        bundledDesktopEntry: _bundledEntry,
        icon: _icon,
      );

      expect(
        home.entry.existsSync(),
        isTrue,
        reason: 'the optional tool only refreshes a cache',
      );
    });

    test('completes when update-desktop-database fails', () async {
      File(home.path('bin/update-desktop-database'))
        ..createSync(recursive: true)
        ..writeAsStringSync('#!/bin/sh\nexit 1\n');
      await Process.run('chmod', <String>[
        '+x',
        home.path('bin/update-desktop-database'),
      ]);

      await home.integrate();

      expect(
        home.entry.existsSync(),
        isTrue,
        reason: 'a failing cache refresh does not undo the entry',
      );
    });
  });
}
