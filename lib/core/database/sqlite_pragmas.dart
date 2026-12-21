import 'package:sqlite3/common.dart';

const int kMobileSqliteCacheSizeKib = 8000;
const int kDesktopSqliteCacheSizeKib = 16000;
const int kSqliteJournalSizeLimitBytes = 64 * 1024 * 1024;

void Function(CommonDatabase) driftSqliteSetup({
  required bool isMobile,
  int? cacheSizeKib,
}) {
  return (CommonDatabase database) => applyDriftSqlitePragmas(
    database,
    isMobile: isMobile,
    cacheSizeKib: cacheSizeKib,
  );
}

void applyDriftSqlitePragmas(
  CommonDatabase database, {
  required bool isMobile,
  int? cacheSizeKib,
}) {
  final int resolvedCacheSizeKib =
      cacheSizeKib ??
      (isMobile ? kMobileSqliteCacheSizeKib : kDesktopSqliteCacheSizeKib);
  database
    ..execute('PRAGMA journal_mode=WAL;')
    ..execute('PRAGMA synchronous=NORMAL;')
    ..execute('PRAGMA cache_size=-$resolvedCacheSizeKib;')
    ..execute('PRAGMA busy_timeout=5000;')
    ..execute('PRAGMA temp_store=MEMORY;')
    ..execute('PRAGMA journal_size_limit=$kSqliteJournalSizeLimitBytes;');
}
