import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/default_keybinds_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';

import '../../../helpers/test_l10n.dart';

DefaultKeybind _savedMedia({required bool favorites}) {
  final ProviderContainer container = ProviderContainer(
    overrides: [favoritesEnabledProvider.overrideWithValue(favorites)],
  );
  addTearDown(container.dispose);
  return container
      .read(defaultKeybindsProvider)
      .firstWhere(
        (DefaultKeybind entry) =>
            entry.action == KeybindAction.chatToggleSavedMedia,
      );
}

void main() {
  test('saved media uses Ctrl or Cmd Shift G by default', () {
    expect(_savedMedia(favorites: false).combo.key, 'g');
    expect(
      keybindActionLabel(testL10n, KeybindAction.chatToggleSavedMedia),
      testL10n.keybindActionToggleSavedMedia,
    );
  });

  test('favorites replace it with Ctrl or Cmd Shift F', () {
    final DefaultKeybind entry = _savedMedia(favorites: true);
    expect(entry.combo.key, 'f');
    expect(entry.combo.ctrlOrMeta, isTrue);
    expect(entry.combo.shift, isTrue);
    expect(
      keybindActionLabel(
        testL10n,
        KeybindAction.chatToggleSavedMedia,
        favorites: true,
      ),
      testL10n.favoriteItemsToggleShortcut,
    );
  });
}
