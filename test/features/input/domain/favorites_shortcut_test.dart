import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/default_keybinds_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';

import '../../../helpers/test_l10n.dart';

DefaultKeybind _favorites() {
  final ProviderContainer container = ProviderContainer();
  addTearDown(container.dispose);
  return container
      .read(defaultKeybindsProvider)
      .firstWhere(
        (DefaultKeybind entry) =>
            entry.action == KeybindAction.chatToggleFavorites,
      );
}

void main() {
  test('Favorites opens with Ctrl or Cmd Shift F', () {
    final DefaultKeybind entry = _favorites();
    expect(entry.combo.key, 'f');
    expect(entry.combo.ctrlOrMeta, isTrue);
    expect(entry.combo.shift, isTrue);
    expect(
      keybindActionLabel(testL10n, KeybindAction.chatToggleFavorites),
      testL10n.favoriteItemsToggleShortcut,
    );
  });

  test('Favorites keeps the shortcut id saved by earlier versions', () {
    expect(
      keybindActionId(KeybindAction.chatToggleFavorites),
      'chat_toggle_saved_media',
    );
    expect(
      keybindActionFromId('chat_toggle_saved_media'),
      KeybindAction.chatToggleFavorites,
    );
  });
}
