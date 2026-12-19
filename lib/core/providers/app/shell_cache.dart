import 'package:fluxer_app/core/database/fluxer_database.dart';

const int kShellCacheGeneration = 1;

const Duration kShellCacheMaxAge = Duration(days: 7);

const Duration _kShellCacheClockSkewTolerance = Duration(minutes: 5);

Future<void> markShellCacheLive(FluxerDatabase database, {DateTime? now}) =>
    database.accountMetaDao.markShellCacheLive(
      generation: kShellCacheGeneration,
      liveAt: now ?? DateTime.now(),
    );

bool isShellCacheFresh(DateTime? liveAt, DateTime now) {
  if (liveAt == null) {
    return false;
  }
  if (liveAt.isAfter(now.add(_kShellCacheClockSkewTolerance))) {
    return false;
  }
  return now.difference(liveAt) <= kShellCacheMaxAge;
}

Future<bool> isShellCacheMarkedFresh(
  FluxerDatabase database, {
  DateTime? now,
}) async {
  final AccountMetaRow? meta = await database.accountMetaDao.read();
  return meta != null &&
      meta.shellCacheGeneration == kShellCacheGeneration &&
      isShellCacheFresh(meta.shellCacheLiveAt, now ?? DateTime.now());
}

Future<bool> isShellCacheTrusted(
  FluxerDatabase database,
  String userId, {
  DateTime? now,
}) async {
  if (!await isShellCacheMarkedFresh(database, now: now)) {
    return false;
  }
  if (await database.userSettingsDao.getSettings(userId) == null) {
    return false;
  }
  return await database.userDao.getUserById(userId) != null;
}
