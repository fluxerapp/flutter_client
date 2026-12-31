import 'dart:io';

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';

class DiskImageCache extends DefaultCacheManager {
  DiskImageCache({Future<Directory> Function()? cacheDirectoryProvider})
    : super(
        stalePeriod: const Duration(days: 30),
        cleanupStrategy: const LruCleanupStrategy(),
        // ignore: undefined_named_parameter -- analyzer resolves the stub export, the dart:io DefaultCacheManager declares it
        cacheDirectoryProvider: cacheDirectoryProvider,
      );

  static const int _kAutomaticMaxObjects = 5000;
  static const int _kSizedMaxObjects = 20000;
  static const int _kUnboundedBytes = 1 << 50;

  static DiskImageCache? get active =>
      switch (CachedNetworkImageProvider.defaultCacheManager) {
        final DiskImageCache cache => cache,
        _ => null,
      };

  DiskImageCacheLimits limits = const DiskImageCacheLimits();

  int get maxNrOfCacheObjects =>
      limits.isAutomatic ? _kAutomaticMaxObjects : _kSizedMaxObjects;

  @override
  int get maxCacheSizeInBytes =>
      limits.isAutomatic ? _kUnboundedBytes : limits.maxBytes;

  @override
  Duration get maxIdleDuration => Duration(days: limits.maxIdleDays);
}
