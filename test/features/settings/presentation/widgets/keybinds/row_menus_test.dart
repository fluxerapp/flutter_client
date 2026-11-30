import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/row_menus.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/fake_mac_permissions.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

final CustomKeybindEntry _muteEntry = CustomKeybindEntry(
  id: 'mute',
  action: keybindActionId(KeybindAction.voiceToggleMute),
  combo: const StoredKeybindCombo(key: 'm', code: 'KeyM', ctrl: true),
);

class _FakePreferences extends KeybindPreferences {
  @override
  KeybindPreferencesState build() =>
      KeybindPreferencesState(customKeybinds: <CustomKeybindEntry>[_muteEntry]);
}

Future<void> _openCustomRowMenu(WidgetTester tester) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        keybindPreferencesProvider.overrideWith(_FakePreferences.new),
      ],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, _) => TextButton(
          onPressed: () => unawaited(
            showCustomKeybindRowMenu(
              context,
              ref,
              position: const Offset(20, 20),
              entry: _muteEntry,
            ),
          ),
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await pumpFluxerFrames(tester);
}

void main() {
  tearDown(resetMacPermissions);

  group('showCustomKeybindRowMenu', () {
    testWidgets('hides the global option on Linux', (
      WidgetTester tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      resetMacPermissions();

      await _openCustomRowMenu(tester);

      expect(
        find.text(testL10n.keybindsDeleteKeybind),
        findsOneWidget,
        reason: 'the row menu itself must be open',
      );
      expect(
        find.text(testL10n.keybindsGlobalKeybind),
        findsNothing,
        reason: 'Linux has no global shortcut backend, so the option is inert',
      );
      await releaseTestWidgetTree(tester);
    });

    testWidgets('offers the global option when the macOS hook is supported', (
      WidgetTester tester,
    ) async {
      installFakeMacPermissions();

      await _openCustomRowMenu(tester);

      expect(
        find.text(testL10n.keybindsGlobalKeybind),
        findsOneWidget,
        reason: 'macOS runs the global hook for voice actions',
      );
      await releaseTestWidgetTree(tester);
    });
  });
}
