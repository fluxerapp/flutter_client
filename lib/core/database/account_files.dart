import 'dart:io';

import 'package:path/path.dart' as p;

const List<String> kSqliteFileSuffixes = <String>[
  '-wal',
  '-shm',
  '-journal',
  '',
];

const String _kDeviceFileName = 'device.sqlite';
const String kLegacyDatabaseFileName = 'fluxer.sqlite';
const String _kAccountsFolderName = 'accounts';

final RegExp _unsafeFileCharacters = RegExp('[^A-Za-z0-9_-]');

class DatabaseFiles {
  const DatabaseFiles(this.root);

  final Directory root;

  File get legacy => File(p.join(root.path, kLegacyDatabaseFileName));

  File get device => File(p.join(root.path, _kDeviceFileName));

  File get devicePartial => File('${device.path}.partial');

  File account(String userId) => File(
    p.join(
      root.path,
      _kAccountsFolderName,
      '${userId.replaceAll(_unsafeFileCharacters, '_')}.sqlite',
    ),
  );

  static Future<void> delete(File file) async {
    for (final String suffix in kSqliteFileSuffixes) {
      final File piece = File('${file.path}$suffix');
      if (piece.existsSync()) {
        await piece.delete();
      }
    }
  }
}
