import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:path/path.dart' as p;

const String _kUrlMimeType = 'x-scheme-handler/fluxer';
const String _kDebugOptIn = 'FLUXER_DESKTOP_INTEGRATION';
// Marks a launcher entry this app wrote for a portable bundle.
const String _kPortableMarker = 'X-Fluxer-Portable=true';
const Duration _kToolTimeout = Duration(seconds: 10);

/// The application id linux/CMakeLists.txt gives a build of [environment].
String linuxApplicationIdFor(AppBuildEnvironment environment) =>
    switch (environment) {
      AppBuildEnvironment.canary when AppBuildEnvironment.localLinux =>
        'com.fluxer.oxygen.custom',
      AppBuildEnvironment.canary => 'com.fluxer.oxygen.canary',
      AppBuildEnvironment.beta ||
      AppBuildEnvironment.stable => 'com.fluxer.oxygen',
    };

String linuxApplicationId() =>
    linuxApplicationIdFor(AppBuildConfig.environment);

/// Throws when the runner registered under another id than this build's
/// channel, so the launcher and autostart entries would name another app.
void checkLinuxRunnerApplicationId() {
  final DynamicLibrary process = DynamicLibrary.process();
  final Pointer<Void> application = process
      .lookupFunction<Pointer<Void> Function(), Pointer<Void> Function()>(
        'g_application_get_default',
      )();
  final Pointer<Utf8> id = application == nullptr
      ? nullptr
      : process.lookupFunction<
          Pointer<Utf8> Function(Pointer<Void>),
          Pointer<Utf8> Function(Pointer<Void>)
        >('g_application_get_application_id')(application);
  final String? runnerId = id == nullptr ? null : id.toDartString();
  if (runnerId != linuxApplicationId()) {
    throw StateError(
      'The runner registered as $runnerId, the '
      '${AppBuildConfig.environment.name} channel is ${linuxApplicationId()}',
    );
  }
}

bool linuxDesktopIsSandboxed(Map<String, String> environment) =>
    environment.containsKey('FLATPAK_ID') || environment.containsKey('SNAP');

/// The file a launcher should start: the AppImage, not its temporary mount.
String linuxLaunchExecutable({
  required Map<String, String> environment,
  required String resolvedExecutable,
}) {
  final String? appImage = environment['APPIMAGE'];
  final String? appDir = environment['APPDIR'];
  // Children of any AppImage inherit both variables. Only the mount that
  // holds this executable proves the AppImage is this app.
  return appImage != null &&
          appImage.isNotEmpty &&
          appDir != null &&
          p.isAbsolute(appDir) &&
          p.isWithin(appDir, resolvedExecutable)
      ? appImage
      : resolvedExecutable;
}

String desktopEntryString(String value) => value
    .replaceAll(r'\', r'\\')
    .replaceAll('\n', r'\n')
    .replaceAll('\t', r'\t')
    .replaceAll('\r', r'\r');

String desktopEntryExecArgument(String argument) {
  final String quoted = argument.replaceAllMapped(
    RegExp(r'["`$\\]'),
    (Match match) => '\\${match[0]}',
  );
  // The spec unescapes the string value before it unquotes Exec arguments.
  return desktopEntryString('"$quoted"').replaceAll('%', '%%');
}

/// Installs the launcher entry, icon and `fluxer://` handler for this
/// installation in the current user's XDG directories.
Future<void> integrateLinuxDesktopForCurrentUser() async {
  checkLinuxRunnerApplicationId();
  if (kDebugMode && Platform.environment[_kDebugOptIn] != '1') {
    return;
  }
  final String applicationId = linuxApplicationId();
  final String data = p.join(p.dirname(Platform.resolvedExecutable), 'data');
  final List<String> changed = await integrateLinuxDesktop(
    environment: Platform.environment,
    resolvedExecutable: Platform.resolvedExecutable,
    applicationId: applicationId,
    bundledDesktopEntry: await File(
      p.join(data, '$applicationId.desktop'),
    ).readAsString(),
    icon: File(p.join(data, 'app_icon.png')),
  );
  if (changed.isNotEmpty) {
    talker.info('[DesktopIntegration] Updated ${changed.join(', ')}');
  }
}

/// Returns the paths it wrote or removed.
@visibleForTesting
Future<List<String>> integrateLinuxDesktop({
  required Map<String, String> environment,
  required String resolvedExecutable,
  required String applicationId,
  required String bundledDesktopEntry,
  required File icon,
}) async {
  final String? dataHome = linuxXdgDirectory(environment, 'XDG_DATA_HOME', [
    '.local',
    'share',
  ]);
  final String? configHome = linuxXdgDirectory(environment, 'XDG_CONFIG_HOME', [
    '.config',
  ]);
  if (linuxDesktopIsSandboxed(environment) ||
      dataHome == null ||
      configHome == null) {
    return const <String>[];
  }
  final String desktopFileName = '$applicationId.desktop';
  final File userEntry = File(
    p.join(dataHome, 'applications', desktopFileName),
  );
  final List<String> changed = <String>[];

  if (_hasSystemEntry(environment, dataHome, desktopFileName)) {
    // The user entry would shadow the package's entry.
    if (userEntry.existsSync() &&
        (await userEntry.readAsLines()).contains(_kPortableMarker)) {
      await userEntry.delete();
      changed.add(userEntry.path);
      await _updateDesktopDatabase(environment, userEntry.parent.path);
    }
    await _setDefaultUrlHandler(configHome, desktopFileName, changed);
    return changed;
  }

  final List<int> iconBytes = await icon.readAsBytes();
  final int? size = squarePngSize(iconBytes);
  if (size == null) {
    talker.warning('[DesktopIntegration] ${icon.path} is not a square PNG');
  } else {
    final File iconTarget = File(
      p.join(
        dataHome,
        'icons',
        'hicolor',
        '${size}x$size',
        'apps',
        '$applicationId.png',
      ),
    );
    if (await _writeIfChanged(iconTarget, iconBytes)) {
      changed.add(iconTarget.path);
    }
  }

  final String executable = linuxLaunchExecutable(
    environment: environment,
    resolvedExecutable: resolvedExecutable,
  );
  // We only write regular files, so any link (stow, home-manager) is the
  // user's, even one adopted from our output or dangling.
  final bool userWroteEntry =
      FileSystemEntity.isLinkSync(userEntry.path) ||
      (userEntry.existsSync() &&
          !(await userEntry.readAsLines()).contains(_kPortableMarker));
  if (!userWroteEntry &&
      await _writeIfChanged(
        userEntry,
        utf8.encode(
          linuxLauncherEntry(
            bundledEntry: bundledDesktopEntry,
            executable: executable,
          ),
        ),
      )) {
    changed.add(userEntry.path);
    await _updateDesktopDatabase(environment, userEntry.parent.path);
  }

  await _setDefaultUrlHandler(configHome, desktopFileName, changed);
  return changed;
}

Future<void> _setDefaultUrlHandler(
  String configHome,
  String desktopFileName,
  List<String> changed,
) async {
  final File mimeapps = File(p.join(configHome, 'mimeapps.list'));
  final String? mimeappsContent = mimeappsWithDefaultHandler(
    mimeapps.existsSync() ? await mimeapps.readAsString() : null,
    desktopFileName: desktopFileName,
  );
  if (mimeappsContent != null) {
    // The list may be a symlink: replace its target, not the link.
    await writeFileAtomically(
      mimeapps.existsSync()
          ? File(await mimeapps.resolveSymbolicLinks())
          : mimeapps,
      utf8.encode(mimeappsContent),
    );
    changed.add(mimeapps.path);
  }
}

@visibleForTesting
String linuxLauncherEntry({
  required String bundledEntry,
  required String executable,
}) {
  final List<String> lines = <String>[];
  for (final String line in const LineSplitter().convert(bundledEntry)) {
    if (line.startsWith('TryExec=') || line == _kPortableMarker) {
      continue;
    }
    if (!line.startsWith('Exec=')) {
      lines.add(line);
      continue;
    }
    final String command = line.substring('Exec='.length);
    final int argumentsStart = command.indexOf(' ');
    lines
      ..add(
        'Exec=${desktopEntryExecArgument(executable)}'
        '${argumentsStart < 0 ? '' : command.substring(argumentsStart)}',
      )
      ..add('TryExec=${desktopEntryString(executable)}')
      ..add(_kPortableMarker);
  }
  return '${lines.join('\n')}\n';
}

/// The edge length of a square PNG, or null for anything else.
@visibleForTesting
int? squarePngSize(List<int> bytes) {
  const List<int> signature = <int>[137, 80, 78, 71, 13, 10, 26, 10];
  if (bytes.length < 24 ||
      !listEquals(bytes.sublist(0, 8), signature) ||
      String.fromCharCodes(bytes.sublist(12, 16)) != 'IHDR') {
    return null;
  }
  final ByteData header = ByteData.sublistView(
    Uint8List.fromList(bytes.sublist(16, 24)),
  );
  final int width = header.getUint32(0);
  return width > 0 && width == header.getUint32(4) ? width : null;
}

/// [content] of a `mimeapps.list` with this app as the `fluxer://` default,
/// or null when a default is already set, including one the user chose.
@visibleForTesting
String? mimeappsWithDefaultHandler(
  String? content, {
  required String desktopFileName,
}) {
  const String group = '[Default Applications]';
  final String entry = '$_kUrlMimeType=$desktopFileName';
  final List<String> lines = content == null
      ? <String>[]
      : const LineSplitter().convert(content);
  final int groupStart = lines.indexOf(group);
  if (groupStart < 0) {
    return <String>[
      ...lines,
      if (lines.isNotEmpty && lines.last.isNotEmpty) '',
      group,
      entry,
      '',
    ].join('\n');
  }
  for (final String line in lines.skip(groupStart + 1)) {
    if (line.startsWith('[')) {
      break;
    }
    if (line.split('=').first.trim() == _kUrlMimeType) {
      return null;
    }
  }
  lines.insert(groupStart + 1, entry);
  return '${lines.join('\n')}\n';
}

/// An XDG base directory, or null when neither [variable] nor `HOME` is an
/// absolute path. The spec says to ignore relative values.
String? linuxXdgDirectory(
  Map<String, String> environment,
  String variable,
  List<String> fallback,
) {
  final String? value = environment[variable];
  if (value != null && p.isAbsolute(value)) {
    return value;
  }
  final String? home = environment['HOME'];
  return home != null && p.isAbsolute(home)
      ? p.joinAll(<String>[home, ...fallback])
      : null;
}

bool _hasSystemEntry(
  Map<String, String> environment,
  String dataHome,
  String desktopFileName,
) {
  final String? value = environment['XDG_DATA_DIRS'];
  final Iterable<String> dirs = value == null || value.isEmpty
      ? const <String>['/usr/local/share', '/usr/share']
      : value.split(':').where(p.isAbsolute);
  for (final String dir in dirs) {
    if (p.equals(dir, dataHome)) {
      continue;
    }
    if (File(p.join(dir, 'applications', desktopFileName)).existsSync()) {
      return true;
    }
  }
  return false;
}

Future<bool> _writeIfChanged(File file, List<int> bytes) async {
  if (file.existsSync() && listEquals(await file.readAsBytes(), bytes)) {
    return false;
  }
  await writeFileAtomically(file, bytes);
  return true;
}

Future<void> writeFileAtomically(File file, List<int> bytes) async {
  await file.parent.create(recursive: true);
  // Per process: canary and stable may publish the same list at once.
  final File partial = File('${file.path}.$pid.partial');
  try {
    await partial.writeAsBytes(bytes, flush: true);
    await partial.rename(file.path);
  } on Object {
    if (partial.existsSync()) {
      await partial.delete();
    }
    rethrow;
  }
}

Future<void> _updateDesktopDatabase(
  Map<String, String> environment,
  String applicationsDir,
) async {
  const String tool = 'update-desktop-database';
  final String? executable = _findOnPath(environment, tool);
  if (executable == null) {
    talker.info('[DesktopIntegration] $tool not found, skipped');
    return;
  }
  try {
    final Process process = await Process.start(executable, <String>[
      applicationsDir,
    ], environment: environment);
    unawaited(process.stdout.drain<void>());
    unawaited(process.stderr.drain<void>());
    final int exitCode = await process.exitCode.timeout(
      _kToolTimeout,
      onTimeout: () {
        process.kill();
        return -1;
      },
    );
    if (exitCode != 0) {
      talker.warning('[DesktopIntegration] $tool exited with $exitCode');
    }
  } on Object catch (error, stackTrace) {
    talker.warning('[DesktopIntegration] $tool failed', error, stackTrace);
  }
}

String? _findOnPath(Map<String, String> environment, String name) {
  for (final String dir in (environment['PATH'] ?? '').split(':')) {
    if (dir.isNotEmpty && File(p.join(dir, name)).existsSync()) {
      return p.join(dir, name);
    }
  }
  return null;
}
