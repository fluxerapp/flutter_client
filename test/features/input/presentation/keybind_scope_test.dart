import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/transmit_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/open_test_device_database.dart';

class _Preferences extends KeybindPreferences {
  @override
  KeybindPreferencesState build() => KeybindPreferencesState(
    customKeybinds: <CustomKeybindEntry>[
      CustomKeybindEntry(
        id: 'ptm',
        action: keybindActionId(KeybindAction.voicePushToMute),
        combo: const StoredKeybindCombo(key: 'F8', code: 'F8'),
      ),
    ],
  );
}

class _Desktop extends InputModalityNotifier {
  @override
  bool build() => false;
}

class _InCall extends VoiceSession {
  @override
  VoiceSessionState build() =>
      const VoiceSessionState(channelId: '10', isConnected: true);
}

void main() {
  testWidgets('switching accounts lets go of push to mute', (tester) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
        inputModalityProvider.overrideWith(_Desktop.new),
        keybindPreferencesProvider.overrideWith(_Preferences.new),
        voiceSessionProvider.overrideWith(_InCall.new),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: KeybindScope(child: SizedBox())),
      ),
    );

    await tester.sendKeyDownEvent(LogicalKeyboardKey.f8);
    await tester.pump();
    expect(container.read(voiceTransmitHoldProvider).pushToMuteHeld, isTrue);

    container
        .read(sessionVisibilityProvider.notifier)
        .show(SessionVisibility.warm);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.sendKeyUpEvent(LogicalKeyboardKey.f8);

    expect(container.read(voiceTransmitHoldProvider).pushToMuteHeld, isFalse);
  });
}
