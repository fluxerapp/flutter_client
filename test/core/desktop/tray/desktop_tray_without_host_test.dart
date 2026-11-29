import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_state.dart';
import 'package:fluxer_app/core/desktop/tray/status_notifier_host_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  group('DesktopTray', () {
    testWidgets('quits on window close while no StatusNotifier host is '
        'registered', (WidgetTester tester) async {
      talker.disable();
      addTearDown(talker.enable);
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
            (Ref ref) => Stream<bool>.value(false),
          ),
        ],
      );
      addTearDown(container.dispose);

      await DesktopTray.start(container);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        windowChannel.name,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('onEvent', <String, Object?>{'eventName': 'close'}),
        ),
        (ByteData? _) {},
      );
      await tester.pump();

      expect(
        windowCalls,
        contains('destroy'),
        reason:
            'Close to tray is on by default, but without a host the tray '
            'icon is never drawn, so close must quit the app.',
      );
      expect(
        windowCalls,
        isNot(contains('hide')),
        reason:
            'A window hidden with no visible tray icon cannot be brought '
            'back.',
      );

      await releaseTestWidgetTree(tester);
    }, skip: !Platform.isLinux);
  });
}
