import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/status_notifier_host_provider.dart';
import 'package:fluxer_app/core/desktop/tray/tray.dart';
import 'package:fluxer_app/core/desktop/tray/tray_state.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';

import '../../../helpers/fake_status_icon.dart';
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
    testWidgets('sends the tray menu once the tray icon exists', (
      WidgetTester tester,
    ) async {
      final FakeStatusIcons icons = FakeStatusIcons();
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

      await DesktopTray.start(container, createIcon: icons.create);
      await tester.pumpWidget(const SizedBox.shrink());
      container
        ..read(_seededTrayMenuStateProvider.notifier).signIn()
        ..read(desktopTrayMenuStateProvider);
      await tester.pump();

      expect(icons.created, hasLength(1));
      final FakeStatusIcon icon = icons.last;
      expect(
        icon.calls.indexOf('setIcon'),
        lessThan(icon.calls.indexOf('setMenu')),
        reason: 'The menu is attached only after the icon has been set.',
      );
      expect(
        icon.menuLabels,
        contains(testL10n.desktopTrayOpenSettings),
        reason:
            'The menu must reflect the signed-in state that changed while '
            'the icon was being created.',
      );
      expect(icon.tooltip, 'Fluxer');

      await releaseTestWidgetTree(tester);
    });
  });
}
