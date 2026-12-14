import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/linux/desktop_integration.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:path/path.dart' as p;

final String _template = File(
  'linux/runner/resources/application.desktop.in',
).readAsStringSync();

String _bundledEntryFor(String applicationId, String name) => _template
    .replaceAll('@APPLICATION_ID@', applicationId)
    .replaceAll('@APPLICATION_NAME@', name);

final String _bundledEntry = _bundledEntryFor(
  'com.fluxer.oxygen',
  'Fluxer Oxygen',
);
final String _canaryBundledEntry = _bundledEntryFor(
  'com.fluxer.oxygen.canary',
  'Fluxer Oxygen Canary',
);
final File _icon = File('linux/runner/resources/app_icon.png');
final bool _isRoot =
    Process.runSync('id', <String>['-u']).stdout.toString().trim() == '0';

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
    String applicationId = 'com.fluxer.oxygen',
    String? bundledEntry,
  }) => integrateLinuxDesktop(
    environment: environment(extra),
    resolvedExecutable: executable,
    applicationId: applicationId,
    bundledDesktopEntry: bundledEntry ?? _bundledEntry,
    icon: _icon,
  );

  Future<List<String>> integrateCanary() => integrate(
    applicationId: 'com.fluxer.oxygen.canary',
    bundledEntry: _canaryBundledEntry,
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

  group('linuxApplicationIdFor', () {
    test('gives stable the base id', () {
      expect(
        linuxApplicationIdFor(AppBuildEnvironment.stable),
        'com.fluxer.oxygen',
        reason: 'stable keeps the id earlier linux builds used',
      );
    });

    test('gives beta the stable id', () {
      expect(
        linuxApplicationIdFor(AppBuildEnvironment.beta),
        'com.fluxer.oxygen',
        reason: 'the macOS beta bundle id is the stable one too',
      );
    });

    test('gives canary its own id', () {
      expect(
        linuxApplicationIdFor(AppBuildEnvironment.canary),
        'com.fluxer.oxygen.canary',
        reason: 'the macOS bundle and windows pack id of canary',
      );
    });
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

    test('keeps a symlinked list a link', () async {
      final File dotfile = File(home.path('dotfiles/mimeapps.list'))
        ..createSync(recursive: true)
        ..writeAsStringSync('[Default Applications]\n');
      Directory(home.path('config')).createSync(recursive: true);
      final Link link = Link(home.path('config/mimeapps.list'))
        ..createSync(dotfile.path);

      await home.integrate();

      expect(
        FileSystemEntity.isLinkSync(link.path),
        isTrue,
        reason: 'a dotfile manager keeps owning the list',
      );
      expect(
        dotfile.readAsStringSync(),
        '[Default Applications]\n'
        'x-scheme-handler/fluxer=com.fluxer.oxygen.desktop\n',
        reason: 'the handler lands in the file the link points at',
      );
    });

    test('leaves the list as it was when it cannot be replaced', () async {
      final Directory config = Directory(home.path('config'))
        ..createSync(recursive: true);
      final File mimeapps = File(home.path('config/mimeapps.list'))
        ..writeAsStringSync('[Default Applications]\ntext/html=a.desktop\n');
      await Process.run('chmod', <String>['555', config.path]);
      addTearDown(() => Process.runSync('chmod', <String>['755', config.path]));

      await expectLater(
        home.integrate(),
        throwsA(isA<FileSystemException>()),
        reason: 'a read-only directory cannot take the new list',
      );
      expect(
        mimeapps.readAsStringSync(),
        '[Default Applications]\ntext/html=a.desktop\n',
        reason: 'the list is replaced whole or not at all',
      );
    }, skip: _isRoot ? 'root ignores directory permissions' : false);

    test('leaves no partial list when the rename fails', () async {
      Directory(home.path('config/mimeapps.list')).createSync(recursive: true);

      await expectLater(
        home.integrate(),
        throwsA(isA<FileSystemException>()),
        reason: 'a file cannot replace a directory',
      );
      expect(
        Directory(
          home.path('config'),
        ).listSync().map((FileSystemEntity entity) => p.basename(entity.path)),
        <String>['mimeapps.list'],
        reason: 'a failed publish cleans up its temporary file',
      );
    });

    test('leaves the temporary list of another process alone', () async {
      final File other = File(home.path('config/mimeapps.list.partial'))
        ..createSync(recursive: true)
        ..writeAsStringSync('[Default Applications]\n');

      await home.integrate();

      expect(
        other.readAsStringSync(),
        '[Default Applications]\n',
        reason: 'canary and stable may publish the list at the same time',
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
        extra: <String, String>{
          'APPIMAGE': '/home/u/Fluxer.AppImage',
          'APPDIR': '/tmp/.mount_fluxer',
        },
      );

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry('"/home/u/Fluxer.AppImage"', '/home/u/Fluxer.AppImage'),
        reason: 'the mount disappears when the appimage exits',
      );
    });

    test('ignores an appimage inherited without a mount', () async {
      await home.integrate(
        extra: <String, String>{'APPIMAGE': '/home/u/Apps/Editor.AppImage'},
      );

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry(
          '"/opt/fluxer/fluxer_oxygen"',
          '/opt/fluxer/fluxer_oxygen',
        ),
        reason: 'a parent appimage leaks APPIMAGE into every child',
      );
    });

    test('ignores an appimage whose mount does not hold this binary', () async {
      await home.integrate(
        extra: <String, String>{
          'APPIMAGE': '/home/u/Apps/Editor.AppImage',
          'APPDIR': '/tmp/.mount_EditorXyz',
        },
      );

      expect(
        home.entry.readAsStringSync(),
        _expectedEntry(
          '"/opt/fluxer/fluxer_oxygen"',
          '/opt/fluxer/fluxer_oxygen',
        ),
        reason: 'the inherited mount belongs to the parent appimage',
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

    test('keeps a launcher entry the user wrote', () async {
      home.entry
        ..createSync(recursive: true)
        ..writeAsStringSync('[Desktop Entry]\nName=My own\nExec=fluxer %u\n');

      await home.integrate();

      expect(
        home.entry.readAsStringSync(),
        '[Desktop Entry]\nName=My own\nExec=fluxer %u\n',
        reason: 'only entries carrying X-Fluxer-Portable are ours',
      );
    });

    test('keeps a launcher entry linked by a dotfile manager', () async {
      final File managed = File(home.path('dotfiles/fluxer.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync('[Desktop Entry]\nName=My own\n');
      home.entry.parent.createSync(recursive: true);
      Link(home.entry.path).createSync(managed.path);

      await home.integrate();

      expect(
        FileSystemEntity.isLinkSync(home.entry.path),
        isTrue,
        reason: 'replacing the link would detach it from the dotfiles',
      );
    });

    test('keeps a dangling launcher link', () async {
      home.entry.parent.createSync(recursive: true);
      Link(home.entry.path).createSync(home.path('dotfiles/missing.desktop'));

      await home.integrate();

      expect(
        FileSystemEntity.isLinkSync(home.entry.path),
        isTrue,
        reason: 'a dotfile manager may not have deployed the target yet',
      );
    });

    test('keeps a launcher link to an adopted copy of its entry', () async {
      await home.integrate();
      final File adopted = File(home.path('dotfiles/fluxer.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync(home.entry.readAsStringSync());
      home.entry.deleteSync();
      Link(home.entry.path).createSync(adopted.path);

      await home.integrate(executable: '/home/u/fluxer/fluxer_oxygen');

      expect(
        FileSystemEntity.isLinkSync(home.entry.path),
        isTrue,
        reason: "the link is the user's even when its target has our marker",
      );
    });

    test('leaves the entry and icon to a system package', () async {
      File(home.path('system/applications/com.fluxer.oxygen.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync(_bundledEntry);

      await home.integrate();

      expect(
        home.files(),
        unorderedEquals(<String>[
          'system/applications/com.fluxer.oxygen.desktop',
          'config/mimeapps.list',
        ]),
        reason: 'the package owns the entry and icon',
      );
    });

    test('makes a system package the fluxer:// default handler', () async {
      File(home.path('system/applications/com.fluxer.oxygen.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync(_bundledEntry);

      await home.integrate();

      expect(
        File(home.path('config/mimeapps.list')).readAsStringSync(),
        '[Default Applications]\n'
        'x-scheme-handler/fluxer=com.fluxer.oxygen.desktop\n',
        reason:
            'without a default xdg-open may pick another fluxer:// handler, '
            'such as the electron client',
      );
    });

    test(
      'keeps a fluxer:// handler the user chose over a system package',
      () async {
        File(home.path('system/applications/com.fluxer.oxygen.desktop'))
          ..createSync(recursive: true)
          ..writeAsStringSync(_bundledEntry);
        final File mimeapps = File(home.path('config/mimeapps.list'))
          ..createSync(recursive: true)
          ..writeAsStringSync(
            '[Default Applications]\n'
            'x-scheme-handler/fluxer=other.desktop\n',
          );

        await home.integrate();

        expect(
          mimeapps.readAsStringSync(),
          '[Default Applications]\n'
          'x-scheme-handler/fluxer=other.desktop\n',
          reason: 'an existing default is the user decision',
        );
      },
    );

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

    test('installs the canary launcher entry under the canary id', () async {
      await home.integrateCanary();

      expect(
        File(
          home.path('data/applications/com.fluxer.oxygen.canary.desktop'),
        ).readAsStringSync(),
        '[Desktop Entry]\n'
        'Type=Application\n'
        'Name=Fluxer Oxygen Canary\n'
        'GenericName=Chat\n'
        'Comment=Chat with friends and communities on Fluxer\n'
        'Exec="/opt/fluxer/fluxer_oxygen" %u\n'
        'TryExec=/opt/fluxer/fluxer_oxygen\n'
        'X-Fluxer-Portable=true\n'
        'Icon=com.fluxer.oxygen.canary\n'
        'Terminal=false\n'
        'Categories=Network;InstantMessaging;Chat;\n'
        'MimeType=x-scheme-handler/fluxer;\n'
        'StartupWMClass=com.fluxer.oxygen.canary\n'
        'StartupNotify=true\n',
        reason:
            'the shell matches windows to the entry whose file name and '
            'StartupWMClass equal the Wayland app id',
      );
    });

    test('installs the canary icon under the canary id', () async {
      await home.integrateCanary();

      expect(
        File(
          home.path(
            'data/icons/hicolor/512x512/apps/com.fluxer.oxygen.canary.png',
          ),
        ).existsSync(),
        isTrue,
        reason: 'Icon=com.fluxer.oxygen.canary resolves by the file name',
      );
    });

    test('makes the canary entry the fluxer:// default handler', () async {
      await home.integrateCanary();

      expect(
        File(home.path('config/mimeapps.list')).readAsStringSync(),
        '[Default Applications]\n'
        'x-scheme-handler/fluxer=com.fluxer.oxygen.canary.desktop\n',
        reason: 'the default names the canary entry file',
      );
    });

    test('keeps the stable entry and handler when canary integrates', () async {
      await home.integrate();
      final String stableEntry = home.entry.readAsStringSync();

      await home.integrateCanary();

      expect(
        home.entry.readAsStringSync(),
        stableEntry,
        reason: 'each channel writes only the entry named by its own id',
      );
      expect(
        File(home.path('config/mimeapps.list')).readAsStringSync(),
        '[Default Applications]\n'
        'x-scheme-handler/fluxer=com.fluxer.oxygen.desktop\n',
        reason: 'the channel that registered first keeps fluxer:// links',
      );
    });

    test('integrates canary next to a stable system package', () async {
      File(home.path('system/applications/com.fluxer.oxygen.desktop'))
        ..createSync(recursive: true)
        ..writeAsStringSync(_bundledEntry);

      await home.integrateCanary();

      expect(
        File(
          home.path('data/applications/com.fluxer.oxygen.canary.desktop'),
        ).existsSync(),
        isTrue,
        reason: 'a stable package provides no canary entry',
      );
    });

    test('completes without update-desktop-database', () async {
      final Map<String, String> environment = home.environment()
        ..remove('PATH');

      await integrateLinuxDesktop(
        environment: environment,
        resolvedExecutable: '/opt/fluxer/fluxer_oxygen',
        applicationId: 'com.fluxer.oxygen',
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
