import 'dart:async';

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

DesktopTrayMenuState _menuState({required bool signedIn}) =>
    DesktopTrayMenuState(
      l10n: testL10n,
      productName: 'Fluxer',
      signedIn: signedIn,
      presenceStatus: null,
      accounts: const <DesktopTrayAccount>[],
      inVoice: false,
      voiceChannelLabel: null,
      selfMute: false,
      selfDeaf: false,
      updaterEnabled: false,
      updateAvailable: false,
    );

class _SeededTrayMenuState extends Notifier<DesktopTrayMenuState> {
  @override
  DesktopTrayMenuState build() => _menuState(signedIn: false);

  void signIn() => state = _menuState(signedIn: true);
}

final NotifierProvider<_SeededTrayMenuState, DesktopTrayMenuState>
_seededTrayMenuStateProvider =
    NotifierProvider<_SeededTrayMenuState, DesktopTrayMenuState>(
      _SeededTrayMenuState.new,
    );

void main() {
  group('DesktopTray', () {
    testWidgets('does not send the tray menu before the tray icon exists', (
      WidgetTester tester,
    ) async {
      final List<String> trayCalls = <String>[];
      final List<Object?> menuLabels = <Object?>[];
      final Completer<void> iconSet = Completer<void>();
      const MethodChannel channel = MethodChannel('tray_manager');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
        MethodCall call,
      ) async {
        switch (call.method) {
          case 'setIcon':
            trayCalls.add(call.method);
            await iconSet.future;
          case 'setContextMenu':
            trayCalls.add(call.method);
            final Map<Object?, Object?> arguments =
                call.arguments as Map<Object?, Object?>;
            final Map<Object?, Object?> menu =
                arguments['menu']! as Map<Object?, Object?>;
            menuLabels
              ..clear()
              ..addAll(
                (menu['items']! as List<Object?>).map(
                  (Object? item) => (item! as Map<Object?, Object?>)['label'],
                ),
              );
        }
        return true;
      });
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          channel,
          null,
        ),
      );
      final ProviderContainer container = ProviderContainer(
        overrides: [
          desktopBehaviorPreferencesProvider.overrideWithBuild(
            (Ref ref, DesktopBehaviorPreferences notifier) =>
                const DesktopBehaviorPreferencesState(coloredTrayIcon: true),
          ),
          desktopTrayMenuStateProvider.overrideWith(
            (Ref ref) => ref.watch(_seededTrayMenuStateProvider),
          ),
          statusNotifierHostRegisteredProvider.overrideWith(
            (Ref ref) => Stream<bool>.value(true),
          ),
        ],
      );
      addTearDown(container.dispose);

      await DesktopTray.start(container);
      await tester.pumpWidget(const SizedBox.shrink());
      container
        ..read(_seededTrayMenuStateProvider.notifier).signIn()
        ..read(desktopTrayMenuStateProvider);
      await tester.pump();

      expect(
        trayCalls,
        <String>['setIcon'],
        reason:
            'The Linux plugin has no indicator until setIcon returns, so an '
            'earlier setContextMenu is dropped with a GLib critical.',
      );

      iconSet.complete();
      await tester.pump();

      expect(
        trayCalls,
        <String>['setIcon', 'setContextMenu'],
        reason:
            'Menu updates skipped while the icon was pending must be '
            'replaced by one setContextMenu once the indicator exists.',
      );
      expect(
        menuLabels,
        contains(testL10n.desktopTrayOpenSettings),
        reason:
            'The menu sent after creation must reflect the signed-in state '
            'that changed while setIcon was pending.',
      );

      await releaseTestWidgetTree(tester);
    });
  });
}
