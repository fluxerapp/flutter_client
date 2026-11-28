import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_matcher.dart';
import 'package:fluxer_app/features/input/domain/keyboard_layout_hints.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('keyboardEventMatchesCombo', () {
    test('matches plain e key', () {
      const KeybindCombo combo = KeybindCombo(key: 'e');
      const KeyEvent event = KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.keyE,
        logicalKey: LogicalKeyboardKey.keyE,
        character: 'e',
        timeStamp: Duration.zero,
      );
      expect(keyboardEventMatchesCombo(combo, event), isTrue);
    });

    test('ignores key repeat', () {
      const KeybindCombo combo = KeybindCombo(key: 'e');
      const KeyEvent event = KeyRepeatEvent(
        physicalKey: PhysicalKeyboardKey.keyE,
        logicalKey: LogicalKeyboardKey.keyE,
        character: 'e',
        timeStamp: Duration.zero,
      );
      expect(keyboardEventStartsComboPress(combo, event), isFalse);
    });
  });

  group('shortcuts overlay fallback', () {
    test('uses slash unless the layout has no slash key', () {
      expect(shortcutsOverlayComboForPlatform().key, '/');
      expect(
        shortcutsOverlayComboForPlatform(
          const KeyboardLayoutHints(hasDirectSlashKey: true),
        ).key,
        '/',
      );
      expect(
        shortcutsOverlayComboForPlatform(
          const KeyboardLayoutHints(hasDirectSlashKey: false),
        ).key,
        '.',
      );
    });
  });
}
