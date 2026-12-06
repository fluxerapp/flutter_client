import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray.dart';
import 'package:fluxer_app/core/talker.dart';

void main() {
  testWidgets('quit ends the app when the tray was never started', (
    WidgetTester tester,
  ) async {
    talker.disable();
    addTearDown(talker.enable);
    const MethodChannel windowChannel = MethodChannel('window_manager');
    final List<String> windowCalls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      windowChannel,
      (MethodCall call) async {
        windowCalls.add(call.method);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        windowChannel,
        null,
      ),
    );
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    DesktopTray.quit(container);
    await tester.pump();

    expect(
      windowCalls,
      contains('destroy'),
      reason:
          'The mobile form factor on a desktop OS never starts the tray, and '
          'a relaunch there must still end this instance.',
    );
  });
}
