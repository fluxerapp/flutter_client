import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/bootstrap/image_cache_config.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/media/disk_image_cache.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';
import 'package:fluxer_app/core/push/android/media/cache.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

final Provider<MediaCache> mediaCacheProvider = Provider<MediaCache>(
  (Ref ref) => const MediaCache(),
);

DiskImageCacheLimits readDiskImageCacheLimits(LocalSettingsStore settings) =>
    DiskImageCacheLimits(
      maxBytes: settings.read(LocalSettingKeys.imageCacheMaxBytes),
      maxIdleDays: settings.read(LocalSettingKeys.imageCacheMaxIdleDays),
    );

class MediaCache {
  const MediaCache();

  Future<int> size() async {
    final int images = await DiskImageCache.active?.getCacheSize() ?? 0;
    final int notifications = Platform.isAndroid
        ? await pushNotificationMediaCacheSize()
        : 0;
    return images + notifications;
  }

  Future<void> clear() async {
    EmojiAssetCache.clearMemory();
    await clearFluxerNetworkImageCaches();
    if (Platform.isAndroid) {
      await clearPushNotificationMediaCache();
    }
  }

  Future<void> applyLimits(DiskImageCacheLimits limits) async {
    final DiskImageCache? cache = DiskImageCache.active;
    if (cache == null) {
      return;
    }
    cache.limits = limits;
    await cache.startCleanup();
  }
}
