import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override, ProviderException;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/bootstrap/app_exit_flush.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/open_test_device_database.dart';

const DeviceFlag _kFlag = DeviceFlag('flag', defaultValue: true);

void main() {
  late FluxerDatabase database;
  late DeviceDatabase device;

  setUp(() {
    talker.disable();
    addTearDown(talker.enable);
    SharedPreferences.setMockInitialValues(<String, Object>{});
    database = openTestDatabase();
    device = openTestDeviceDatabase();
  });

  ProviderContainer open({List<Override> overrides = const <Override>[]}) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(database),
        deviceDatabaseProvider.overrideWithValue(device),
        ...overrides,
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('flushAppForExit', () {
    test('persists a local setting still inside its write delay', () async {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = open();
        final LocalSettingsStore store = container.read(
          localSettingsStoreProvider,
        );
        unawaited(store.load());
        async.flushMicrotasks();
        store.write(_kFlag, false);
        unawaited(flushAppForExit(container));
        async.flushMicrotasks();
      });

      final LocalSettingsStore reopened = LocalSettingsStore(() => device);
      await reopened.load();
      expect(
        reopened.read(_kFlag),
        isFalse,
        reason:
            'A setting changed just before quitting must reach the database '
            'before the process ends, not wait for the write delay.',
      );
    });

    test('runs once when two exit paths race', () async {
      int batcherFlushes = 0;
      final ProviderContainer container = open(
        overrides: [
          gatewayWriteBatcherFlushAllProvider.overrideWithValue(
            () async => batcherFlushes++,
          ),
        ],
      )..read(gatewayWriteBatcherFlushAllProvider);

      await Future.wait(<Future<void>>[
        flushAppForExit(container),
        flushAppForExit(container),
      ]);
      await flushAppForExit(container);

      expect(
        batcherFlushes,
        1,
        reason: 'Restart followed by SIGTERM must flush once, not per signal.',
      );
    });

    test('flushes the write batchers after the settings store fails to '
        'build', () async {
      int batcherFlushes = 0;
      final ProviderContainer container = open(
        overrides: [
          localSettingsStoreProvider.overrideWith(
            (Ref ref) => throw StateError('no store'),
          ),
          gatewayWriteBatcherFlushAllProvider.overrideWithValue(
            () async => batcherFlushes++,
          ),
        ],
      )..read(gatewayWriteBatcherFlushAllProvider);
      expect(
        () => container.read(localSettingsStoreProvider),
        throwsA(isA<ProviderException>()),
        reason: 'The store is mounted in its error state, as after a crash.',
      );

      await flushAppForExit(container);

      expect(
        batcherFlushes,
        1,
        reason: 'A failing step must not skip the steps after it.',
      );
    });

    test(
      'completes when the write batchers fail to rebuild after logout',
      () async {
        final ProviderContainer container = open(
          overrides: [
            gatewayWriteBatcherFlushAllProvider.overrideWith(
              (Ref ref) => throw StateError('no active account'),
            ),
          ],
        );
        expect(
          () => container.read(gatewayWriteBatcherFlushAllProvider),
          throwsA(isA<ProviderException>()),
          reason: 'The message batcher needs an account to rebuild.',
        );

        await expectLater(
          flushAppForExit(container),
          completes,
          reason:
              'Quitting after logout must still reach the window destroy '
              'instead of failing inside the flush.',
        );
      },
    );

    test('finishes when a write batcher flush never completes', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = open(
          overrides: [
            gatewayWriteBatcherFlushAllProvider.overrideWithValue(
              () => Completer<void>().future,
            ),
          ],
        )..read(gatewayWriteBatcherFlushAllProvider);
        bool done = false;
        unawaited(flushAppForExit(container).then((_) => done = true));

        async.elapse(const Duration(milliseconds: 1999));
        expect(
          done,
          isFalse,
          reason: 'The step gets its full two seconds before being abandoned.',
        );
        async.elapse(const Duration(milliseconds: 1));
        expect(done, isTrue, reason: 'A stuck step must not hang the quit.');
      });
    });
  });
}
