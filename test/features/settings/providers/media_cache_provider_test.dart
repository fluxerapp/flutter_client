import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';
import 'package:fluxer_app/core/media/media_cache.dart';
import 'package:fluxer_app/features/settings/providers/preferences/media_cache_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/fake_media_cache.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late DeviceDatabase database;
  late LocalSettingsStore settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    database = DeviceDatabase.using(NativeDatabase.memory());
    settings = LocalSettingsStore(() => database);
    await settings.load();
  });

  tearDown(() async {
    settings.dispose();
    await database.close();
  });

  ProviderContainer containerWith(FakeMediaCache cache) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        localSettingsStoreProvider.overrideWithValue(settings),
        mediaCacheProvider.overrideWithValue(cache),
      ],
    );
    addTearDown(container.dispose);
    container
      ..listen(mediaCacheLimitsProvider, (_, _) {})
      ..listen(mediaCacheUsageProvider, (_, _) {});
    return container;
  }

  test('limits apply right away and survive a restart', () async {
    final FakeMediaCache cache = FakeMediaCache();
    final ProviderContainer container = containerWith(cache);
    expect(
      container.read(mediaCacheLimitsProvider),
      const DiskImageCacheLimits(),
    );

    final MediaCacheLimits limits = container.read(
      mediaCacheLimitsProvider.notifier,
    );
    await limits.setMaxBytes(100 << 20);
    await limits.setMaxIdleDays(7);

    const DiskImageCacheLimits expected = DiskImageCacheLimits(
      maxBytes: 100 << 20,
      maxIdleDays: 7,
    );
    expect(container.read(mediaCacheLimitsProvider), expected);
    expect(cache.applied.last, expected);

    await settings.flush();
    final LocalSettingsStore restarted = LocalSettingsStore(() => database);
    addTearDown(restarted.dispose);
    await restarted.load();
    expect(readDiskImageCacheLimits(restarted), expected);
  });

  test('clearing refreshes the usage', () async {
    final ProviderContainer container = containerWith(
      FakeMediaCache(bytes: 2048),
    );
    expect(await container.read(mediaCacheUsageProvider.future), 2048);
    expect(
      await container.read(mediaCacheUsageProvider.notifier).clear(),
      isTrue,
    );
    expect(await container.read(mediaCacheUsageProvider.future), 0);
  });

  test('reports a failed clear', () async {
    final ProviderContainer container = containerWith(
      FakeMediaCache(bytes: 2048, failsToClear: true),
    );
    expect(
      await container.read(mediaCacheUsageProvider.notifier).clear(),
      isFalse,
    );
    expect(await container.read(mediaCacheUsageProvider.future), 2048);
  });
}
