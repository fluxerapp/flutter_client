import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/device/tables/pending_preferences.dart';

part 'pending_preferences_dao.g.dart';

@DriftAccessor(tables: [PendingPreferences])
class PendingPreferencesDao extends DatabaseAccessor<DeviceDatabase>
    with _$PendingPreferencesDaoMixin {
  PendingPreferencesDao(super.attachedDatabase);

  Future<void> stage(String userId, Map<String, Object?> values) =>
      into(pendingPreferences).insertOnConflictUpdate(
        PendingPreferencesCompanion.insert(
          userId: userId,
          valuesJson: jsonEncode(values),
        ),
      );

  Future<Map<String, Object?>?> getFor(String userId) async {
    final PendingPreferencesRow? row =
        await (select(
              pendingPreferences,
            )..where((PendingPreferences table) => table.userId.equals(userId)))
            .getSingleOrNull();
    return row == null ? null : _decode(row);
  }

  Future<Map<String, Map<String, Object?>>> getAll() async =>
      <String, Map<String, Object?>>{
        for (final PendingPreferencesRow row in await select(
          pendingPreferences,
        ).get())
          row.userId: _decode(row),
      };

  Future<void> remove(String userId) => (delete(
    pendingPreferences,
  )..where((PendingPreferences table) => table.userId.equals(userId))).go();

  Map<String, Object?> _decode(PendingPreferencesRow row) =>
      (jsonDecode(row.valuesJson) as Map<String, dynamic>)
          .cast<String, Object?>();
}
