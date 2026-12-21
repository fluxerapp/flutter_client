import 'dart:io';

import 'package:fluxer_app/core/database/account_files.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:sqlite3/sqlite3.dart';

Future<T?> withDeviceDatabaseIfReady<T>(
  Future<T?> Function(DeviceDatabase database) read,
) async {
  final DatabaseFiles files = await resolveDatabaseFiles();
  if (!files.device.existsSync()) {
    return null;
  }
  final DeviceDatabase database = DeviceDatabase.using(
    openShortLivedSqliteConnection(files.device),
  );
  try {
    return await read(database);
  } finally {
    await database.close();
  }
}

Future<T?> withAccountDatabaseIfReady<T>(
  String? userId,
  Future<T?> Function(FluxerDatabase database) read,
) async {
  if (userId == null || userId.isEmpty) {
    return null;
  }
  final DatabaseFiles files = await resolveDatabaseFiles();
  final File file = files.account(userId);
  if (!file.existsSync() || _schemaVersionOf(file) != kFluxerSchemaVersion) {
    return null;
  }
  final FluxerDatabase database = FluxerDatabase.readyAccountFile(file);
  try {
    return await read(database);
  } finally {
    await database.close();
  }
}

int? _schemaVersionOf(File file) {
  try {
    final Database database = sqlite3.open(file.path, mode: OpenMode.readOnly);
    try {
      return database.userVersion;
    } finally {
      database.close();
    }
  } on SqliteException {
    return null;
  }
}
