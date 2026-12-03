import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_state.dart';
import 'package:fluxer_app/core/desktop/tray/status_notifier_host_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  group('DesktopTray', () {
    testWidgets('shows the window hidden to tray once the StatusNotifier '
        'host stays gone past the grace period', (WidgetTester tester) async {
      const MethodChannel trayChannel = MethodChannel('tray_manager');
      const MethodChannel windowChannel = MethodChannel('window_manager');
      final List<String> windowCalls = <String>[];
      tester.binding.defaultBinaryMessenger
        ..setMockMethodCallHandler(trayChannel, (MethodCall call) async => true)
        ..setMockMethodCallHandler(windowChannel, (MethodCall call) async {
          windowCalls.add(call.method);
          return call.method.startsWith('is') ? false : null;
        });
      addTearDown(
        () => tester.binding.defaultBinaryMessenger
          ..setMockMethodCallHandler(trayChannel, null)
          ..setMockMethodCallHandler(windowChannel, null),
      );
      final StreamController<bool> host = StreamController<bool>();
      addTearDown(() => unawaited(host.close()));
      final ProviderContainer container = ProviderContainer(
        overrides: [
          desktopBehaviorPreferencesProvider.overrideWithBuild(
            (Ref ref, DesktopBehaviorPreferences notifier) =>
                const DesktopBehaviorPreferencesState(coloredTrayIcon: true),
          ),
          desktopTrayMenuStateProvider.overrideWith(
            (Ref ref) => DesktopTrayMenuState(
              l10n: testL10n,
              productName: 'Fluxer',
              signedIn: false,
              presenceStatus: null,
              accounts: const <DesktopTrayAccount>[],
              inVoice: false,
              voiceChannelLabel: null,
              selfMute: false,
              selfDeaf: false,
              updaterEnabled: false,
              updateAvailable: false,
            ),
          ),
          statusNotifierHostRegisteredProvider.overrideWith(
            (Ref ref) => host.stream,
          ),
        ],
      );
      addTearDown(container.dispose);

      await DesktopTray.start(container);
      await tester.pumpWidget(const SizedBox.shrink());
      host.add(true);
      await tester.pump();
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        windowChannel.name,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('onEvent', <String, Object?>{'eventName': 'close'}),
        ),
        (ByteData? _) {},
      );
      await tester.pump();

      expect(windowCalls, <String>[
        'isFullScreen',
        'hide',
      ], reason: 'With a host registered, close hides the window to the tray.');

      windowCalls.clear();
      host.add(false);
      await tester.pump(const Duration(seconds: 9));

      expect(
        windowCalls,
        isNot(contains('show')),
        reason:
            'A host loss shorter than the 10 second grace may be a panel '
            'restart, so the window stays hidden.',
      );

      await tester.pump(const Duration(seconds: 2));

      expect(
        windowCalls,
        contains('show'),
        reason:
            'Once the host has been gone for the grace period the tray icon '
            'is not drawn, so the hidden window is the only way back.',
      );

      await releaseTestWidgetTree(tester);
    }, skip: !Platform.isLinux);
  });
}
