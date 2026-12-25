import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/desktop/windows/file_reveal.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

const MethodChannel _macPlatformChannel = MethodChannel(
  'fluxer_app/desktop_platform',
);
const Duration _kRevealTimeout = Duration(seconds: 5);

Future<void> openDesktopFile(String filePath) async {
  await launchUrl(Uri.file(filePath), mode: LaunchMode.externalApplication);
}

Future<void> revealDesktopFile(String filePath) async {
  if (Platform.isMacOS) {
    await _macPlatformChannel.invokeMethod<void>('revealFile', <String, String>{
      'path': filePath,
    });
    return;
  }
  final bool revealed = Platform.isWindows
      ? revealWindowsFile(filePath)
      : await revealLinuxFileWithFallbacks(filePath);
  if (!revealed) {
    await openDesktopFile(p.dirname(filePath));
  }
}

@visibleForTesting
Future<bool> revealLinuxFileWithFallbacks(
  String filePath, {
  Future<bool> Function(String path)? openDirectoryPortal,
  Future<bool> Function(String path)? fileManagerShowItems,
}) async {
  final Future<bool> Function(String) portal =
      openDirectoryPortal ?? _revealViaOpenUriPortal;
  if (await portal(filePath)) {
    return true;
  }
  final Future<bool> Function(String) fileManager =
      fileManagerShowItems ?? _revealViaFileManager1;
  return await fileManager(filePath);
}

Future<bool> _revealViaOpenUriPortal(String filePath) async {
  final File file = File(filePath);
  if (!file.existsSync()) {
    return false;
  }
  RandomAccessFile? raf;
  final DBusClient client = DBusClient.session();
  try {
    raf = await file.open();
    await DBusRemoteObject(
          client,
          name: 'org.freedesktop.portal.Desktop',
          path: DBusObjectPath('/org/freedesktop/portal/desktop'),
        )
        .callMethod(
          'org.freedesktop.portal.OpenURI',
          'OpenDirectory',
          <DBusValue>[
            const DBusString(''),
            DBusUnixFd(ResourceHandle.fromFile(raf)),
            DBusDict.stringVariant(const <String, DBusValue>{}),
          ],
          replySignature: DBusSignature('o'),
        )
        .timeout(_kRevealTimeout);
    return true;
  } on Object {
    return false;
  } finally {
    await client.close().catchError((_) {});
    await raf?.close().catchError((_) {});
  }
}

Future<bool> _revealViaFileManager1(String filePath) async {
  final DBusClient client = DBusClient.session();
  try {
    await DBusRemoteObject(
          client,
          name: 'org.freedesktop.FileManager1',
          path: DBusObjectPath('/org/freedesktop/FileManager1'),
        )
        .callMethod('org.freedesktop.FileManager1', 'ShowItems', <DBusValue>[
          DBusArray.string(<String>[Uri.file(filePath).toString()]),
          const DBusString(''),
        ], replySignature: DBusSignature(''))
        .timeout(_kRevealTimeout);
    return true;
  } on Object {
    return false;
  } finally {
    await client.close().catchError((_) {});
  }
}
