import 'dart:io';
import 'dart:typed_data';

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/media/disk_image_cache.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';
import 'package:fluxer_app/core/media/media_cache.dart';

const int _kFileBytes = 1000;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory root;
  late DiskImageCache cache;
  late BaseCacheManager previous;
  final DateTime start = DateTime(2026, 12, 31);

  setUp(() async {
    root = await Directory.systemTemp.createTemp('disk_image_cache_test');
    cache = DiskImageCache(cacheDirectoryProvider: () async => root);
    previous = CachedNetworkImageProvider.defaultCacheManager;
    CachedNetworkImageProvider.defaultCacheManager = cache;
  });

  tearDown(() async {
    CachedNetworkImageProvider.defaultCacheManager = previous;
    await cache.dispose();
    await root.delete(recursive: true);
  });

  Future<void> storeAt(DateTime time, String key) => withClock(
    Clock.fixed(time),
    () => cache.putFile('https://example.com/$key', Uint8List(_kFileBytes)),
  );

  Future<bool> has(String key) async =>
      await cache.getFileFromCache('https://example.com/$key') != null;

  test(
    'a smaller limit removes the least recently used files at once',
    () async {
      await storeAt(start, 'a');
      await storeAt(start.add(const Duration(minutes: 1)), 'b');
      await storeAt(start.add(const Duration(minutes: 2)), 'c');
      await withClock(
        Clock.fixed(start.add(const Duration(minutes: 3))),
        () async {
          await cache.getFileFromCache('https://example.com/a');
          await pumpEventQueue();
        },
      );
      expect(await const MediaCache().size(), 3 * _kFileBytes);

      await withClock(
        Clock.fixed(start.add(const Duration(minutes: 10))),
        () => const MediaCache().applyLimits(
          const DiskImageCacheLimits(maxBytes: 2 * _kFileBytes),
        ),
      );

      expect(await const MediaCache().size(), 2 * _kFileBytes);
      expect(await has('b'), isFalse);
      expect(await has('a'), isTrue);
      expect(await has('c'), isTrue);
    },
  );

  test('a size limit keeps holding for files stored later', () async {
    await const MediaCache().applyLimits(
      const DiskImageCacheLimits(maxBytes: 2 * _kFileBytes),
    );
    for (int i = 0; i < 4; i++) {
      await storeAt(start.add(Duration(minutes: i)), '$i');
      await pumpEventQueue();
    }
    await withClock(
      Clock.fixed(start.add(const Duration(minutes: 10))),
      cache.startCleanup,
    );
    expect(await const MediaCache().size(), 2 * _kFileBytes);
    expect(await has('3'), isTrue);
  });

  test('a shorter keep time removes files that were not shown', () async {
    await storeAt(start, 'old');
    await storeAt(start.add(const Duration(days: 6)), 'new');
    await withClock(
      Clock.fixed(start.add(const Duration(days: 8))),
      () => const MediaCache().applyLimits(
        const DiskImageCacheLimits(maxIdleDays: 7),
      ),
    );
    expect(await has('old'), isFalse);
    expect(await has('new'), isTrue);
  });

  test('the automatic limit keeps everything recent', () async {
    await storeAt(start, 'a');
    await storeAt(start, 'b');
    await withClock(
      Clock.fixed(start.add(const Duration(days: 1))),
      () => const MediaCache().applyLimits(const DiskImageCacheLimits()),
    );
    expect(await const MediaCache().size(), 2 * _kFileBytes);
  });

  test('the automatic limit is not the package default of 200 files', () async {
    for (int i = 0; i < 250; i++) {
      await storeAt(start, '$i');
    }
    await withClock(
      Clock.fixed(start.add(const Duration(days: 1))),
      () => const MediaCache().applyLimits(const DiskImageCacheLimits()),
    );
    expect(await const MediaCache().size(), 250 * _kFileBytes);
  });

  test('clearing removes every file and the cache keeps working', () async {
    await storeAt(start, 'a');
    await storeAt(start, 'b');
    await const MediaCache().clear();
    expect(await const MediaCache().size(), 0);
    await storeAt(start, 'c');
    expect(await const MediaCache().size(), _kFileBytes);
  });
}
