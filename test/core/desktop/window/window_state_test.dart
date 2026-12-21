import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/desktop/window/window_state.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../helpers/open_test_device_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel windowChannel = MethodChannel('window_manager');

  group('DesktopWindowStateTracker', () {
    late LocalSettingsStore store;

    setUp(() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final DeviceDatabase database = openTestDeviceDatabase();
      store = LocalSettingsStore(() => database);
      addTearDown(store.dispose);
      await store.load();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            windowChannel,
            (MethodCall call) async => switch (call.method) {
              'getBounds' => <String, Object>{
                'x': 10.0,
                'y': 20.0,
                'width': 900.0,
                'height': 700.0,
              },
              _ => false,
            },
          );
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(windowChannel, null),
      );
    });

    test('flush saves a move still inside its debounce', () {
      fakeAsync((FakeAsync async) {
        final DesktopWindowStateTracker tracker = DesktopWindowStateTracker(
          const Rect.fromLTWH(0, 0, 800, 600),
          store,
        )..onWindowMove();
        unawaited(tracker.flush());
        async.flushMicrotasks();

        expect(
          readDesktopWindowState(store)?.bounds,
          const Rect.fromLTWH(10, 20, 900, 700),
          reason:
              'Quitting right after moving the window must keep the new '
              'position.',
        );
      });
    });
  });
}
