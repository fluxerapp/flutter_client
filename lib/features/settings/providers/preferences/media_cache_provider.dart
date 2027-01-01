import 'dart:async';

import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';
import 'package:fluxer_app/core/media/media_cache.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'media_cache_provider.g.dart';

@riverpod
class MediaCacheLimits extends _$MediaCacheLimits {
  @override
  DiskImageCacheLimits build() {
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    void sync() => state = readDiskImageCacheLimits(store);
    store.addListener(sync);
    ref.onDispose(() => store.removeListener(sync));
    return readDiskImageCacheLimits(store);
  }

  Future<void> setMaxBytes(int value) =>
      _write(LocalSettingKeys.imageCacheMaxBytes, value);

  Future<void> setMaxIdleDays(int value) =>
      _write(LocalSettingKeys.imageCacheMaxIdleDays, value);

  Future<void> _write(DeviceSettingKey<int> key, int value) async {
    final LocalSettingsStore store = ref.read(localSettingsStoreProvider)
      ..write(key, value);
    try {
      await ref
          .read(mediaCacheProvider)
          .applyLimits(readDiskImageCacheLimits(store));
    } on Object catch (error, stackTrace) {
      talker.warning('[MediaCache] Failed to apply limits', error, stackTrace);
    }
    if (ref.mounted) {
      ref.invalidate(mediaCacheUsageProvider);
    }
  }
}

@riverpod
class MediaCacheUsage extends _$MediaCacheUsage {
  @override
  Future<int> build() => ref.watch(mediaCacheProvider).size();

  Future<bool> clear() async {
    final MediaCache cache = ref.read(mediaCacheProvider);
    bool cleared = true;
    try {
      await cache.clear();
    } on Object catch (error, stackTrace) {
      talker.error('[MediaCache] Failed to clear', error, stackTrace);
      cleared = false;
    }
    if (ref.mounted) {
      ref.invalidateSelf();
    }
    return cleared;
  }
}
