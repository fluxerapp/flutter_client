import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/account_files.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';

typedef LegacyTokenSaver =
    Future<void> Function({required String userId, required String token});

typedef SplitDatabaseOpener = QueryExecutor Function(File file);

const String _kLegacyVapidUserPrefix = '__unified_push_vapid__:';

enum SplitStage { deviceBuilt, deviceCommitted, contentClosed }

Future<void> splitLegacyDatabase({
  required DatabaseFiles files,
  required SplitDatabaseOpener open,
  LegacyTokenSaver? saveLegacyToken,
  @visibleForTesting void Function(SplitStage stage)? onStage,
}) async {
  if (!files.legacy.existsSync()) {
    return;
  }
  await files.device.parent.create(recursive: true);
  final RandomAccessFile lock = await File(
    '${files.device.path}.split-lock',
  ).open(mode: FileMode.append);
  try {
    await lock.lock(FileLock.blockingExclusive);
    if (!files.legacy.existsSync()) {
      return;
    }
    final FluxerDatabase legacy = FluxerDatabase.beforeSplit(
      open(files.legacy),
    );
    String? owner;
    try {
      if (!files.device.existsSync()) {
        await _buildDeviceDatabase(
          legacy: legacy,
          files: files,
          open: open,
          saveLegacyToken: saveLegacyToken,
        );
        onStage?.call(SplitStage.deviceBuilt);
        await files.devicePartial.rename(files.device.path);
        onStage?.call(SplitStage.deviceCommitted);
      }
      owner = await _contentOwner(legacy);
      await legacy.customStatement('PRAGMA wal_checkpoint(TRUNCATE)');
    } finally {
      await legacy.close();
    }
    onStage?.call(SplitStage.contentClosed);
    final File? target = owner == null ? null : files.account(owner);
    if (target == null || target.existsSync()) {
      await DatabaseFiles.delete(files.legacy);
      return;
    }
    await target.parent.create(recursive: true);
    for (final String suffix in <String>['-wal', '']) {
      final File piece = File('${files.legacy.path}$suffix');
      if (piece.existsSync()) {
        await piece.rename('${target.path}$suffix');
      }
    }
    await DatabaseFiles.delete(files.legacy);
  } finally {
    await lock.close();
  }
}

Future<void> _buildDeviceDatabase({
  required FluxerDatabase legacy,
  required DatabaseFiles files,
  required SplitDatabaseOpener open,
  required LegacyTokenSaver? saveLegacyToken,
}) async {
  await DatabaseFiles.delete(files.devicePartial);
  final List<Map<String, Object?>> sessions = await _rows(
    legacy,
    'auth_sessions',
  );
  if (saveLegacyToken != null) {
    for (final Map<String, Object?> row in sessions) {
      final Object? token = row['token'];
      if (token is String && token.isNotEmpty) {
        await saveLegacyToken(userId: row['user_id']! as String, token: token);
      }
    }
  }
  final DeviceDatabase device = DeviceDatabase.using(open(files.devicePartial));
  try {
    await device.transaction(() async {
      await _copyAccounts(device, sessions);
      await _copyPushRows(
        device,
        await _rows(legacy, 'mobile_push_registrations'),
      );
      for (final String table in <String>[
        'recent_instances',
        'local_settings',
      ]) {
        for (final Map<String, Object?> row in await _rows(legacy, table)) {
          await _insert(device, table, row);
        }
      }
      for (final Map<String, Object?> row in await _rows(
        legacy,
        'user_preferences',
      )) {
        await device.pendingPreferencesDao.stage(
          row['user_id']! as String,
          row,
        );
      }
    });
    await device.customStatement('PRAGMA wal_checkpoint(TRUNCATE)');
  } finally {
    await device.close();
  }
}

Future<void> _copyAccounts(
  DeviceDatabase device,
  List<Map<String, Object?>> sessions,
) async {
  for (final Map<String, Object?> row in sessions) {
    final String userId = row['user_id']! as String;
    final int lastActive = row['last_active'] as int? ?? 0;
    await _insert(device, 'accounts', <String, Object?>{
      'user_id': userId,
      'username': row['username'],
      'global_name': row['global_name'],
      'discriminator': row['discriminator'],
      'avatar': row['avatar'],
      'email': row['email'],
      'is_valid': row['is_valid'] ?? 1,
      'instance_snapshot_json': row['instance_snapshot_json'],
      'last_focused_at': lastActive,
      'created_at': row['created_at'] ?? lastActive,
    });
  }
  await _insert(device, 'device_state', <String, Object?>{
    'id': 1,
    'active_user_id': _newestValidUserId(sessions),
  });
}

Future<void> _copyPushRows(
  DeviceDatabase device,
  List<Map<String, Object?>> rows,
) async {
  for (final Map<String, Object?> row in rows) {
    final String userId = row['user_id']! as String;
    if (!userId.startsWith(_kLegacyVapidUserPrefix)) {
      await _insert(device, 'push_registrations', row);
      continue;
    }
    final Object? key = row['vapid_public_key'];
    if (key is String && key.isNotEmpty) {
      await device.pushRegistrationDao.saveVapidForInstance(
        instanceId: userId.substring(_kLegacyVapidUserPrefix.length),
        vapidPublicKey: key,
      );
    }
  }
}

Future<String?> _contentOwner(FluxerDatabase legacy) async {
  final Set<String> loaded = <String>{
    for (final Map<String, Object?> row in await _rows(
      legacy,
      'user_settings_table',
    ))
      row['user_id']! as String,
  };
  if (loaded.length < 2) {
    return loaded.firstOrNull;
  }
  final List<Map<String, Object?>> sessions = await _rows(
    legacy,
    'auth_sessions',
  );
  final String? active = _newestValidUserId(sessions);
  return loaded.contains(active) ? active : null;
}

String? _newestValidUserId(List<Map<String, Object?>> sessions) {
  String? active;
  int newest = -1;
  for (final Map<String, Object?> row in sessions) {
    final int lastActive = row['last_active'] as int? ?? 0;
    if (row['is_valid'] != 0 && lastActive > newest) {
      newest = lastActive;
      active = row['user_id']! as String;
    }
  }
  return active;
}

Future<List<Map<String, Object?>>> _rows(
  GeneratedDatabase database,
  String table,
) async {
  if (!await sqliteTableExists(database, tableName: table)) {
    return const <Map<String, Object?>>[];
  }
  final List<QueryRow> rows = await database
      .customSelect('SELECT * FROM $table')
      .get();
  return <Map<String, Object?>>[for (final QueryRow row in rows) row.data];
}

Future<void> _insert(
  GeneratedDatabase database,
  String table,
  Map<String, Object?> row,
) => database.customStatement(
  'INSERT OR REPLACE INTO $table (${row.keys.join(', ')}) '
  'VALUES (${List<String>.filled(row.length, '?').join(', ')})',
  row.values.toList(),
);
