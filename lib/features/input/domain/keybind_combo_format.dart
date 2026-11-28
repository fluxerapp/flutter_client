import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/defaults_shortcut_display_kind.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';

List<String> formatKeybindModifierChips(KeybindCombo combo) {
  final List<String> chips = <String>[];
  final bool isMacOS = isMacOsKeybindPlatform;

  if (combo.ctrlOrMeta) {
    chips.add(isMacOS ? '⌘' : 'Ctrl');
  } else {
    if (combo.ctrl) {
      chips.add('Ctrl');
    }
    if (combo.meta) {
      chips.add('⌘');
    }
  }
  if (combo.alt) {
    chips.add(isMacOS ? '⌥' : 'Alt');
  }
  if (combo.shift) {
    chips.add(isMacOS ? '⇧' : 'Shift');
  }
  return chips;
}

const Map<String, String> _kCodeKeyLabels = <String, String>{
  'BracketLeft': '[',
  'BracketRight': ']',
  'Quote': "'",
  'Backquote': '`',
  'Minus': '-',
  'Equal': '=',
  'Comma': ',',
  'Period': '.',
  'Slash': '/',
  'Backslash': r'\',
  'Semicolon': ';',
  'Space': ' ',
};

String _keyForCombo(KeybindCombo combo) {
  if (combo.key.isNotEmpty) {
    return combo.key;
  }
  final String code = combo.code ?? '';
  if (code.startsWith('Key') && code.length == 4) {
    return code.substring(3);
  }
  if (code.startsWith('Digit') && code.length == 6) {
    return code.substring(5);
  }
  return _kCodeKeyLabels[code] ?? code;
}

List<String> formatKeybindComboChips(KeybindCombo combo) {
  final String key = _keyForCombo(combo);
  final bool isMacOS = isMacOsKeybindPlatform;
  final String? own = switch (key) {
    'Shift' => isMacOS ? '⇧' : 'Shift',
    'Control' => 'Ctrl',
    'Alt' => isMacOS ? '⌥' : 'Alt',
    'Meta' => '⌘',
    _ => null,
  };
  if (own != null) {
    return <String>[
      for (final String chip in formatKeybindModifierChips(combo))
        if (chip != own) chip,
      own,
    ];
  }
  final List<String> chips = formatKeybindModifierChips(combo);
  final String keyLabel = _formatKeyLabel(key);
  if (keyLabel.isNotEmpty) {
    chips.add(keyLabel);
  }
  return chips;
}

List<String> formatDefaultKeybindChips({
  required KeybindCombo combo,
  required DefaultsShortcutDisplayKind displayKind,
}) {
  switch (displayKind) {
    case DefaultsShortcutDisplayKind.anyKey:
      return const <String>['ANY KEY'];
    case DefaultsShortcutDisplayKind.spaceOrEnter:
      return const <String>['Space', 'Enter'];
    case DefaultsShortcutDisplayKind.normal:
      return formatKeybindComboChips(combo);
  }
}

String _formatKeyLabel(String key) {
  switch (key) {
    case ' ':
      return 'Space';
    case 'ArrowUp':
      return '↑';
    case 'ArrowDown':
      return '↓';
    case 'ArrowLeft':
      return '←';
    case 'ArrowRight':
      return '→';
    case 'PageUp':
      return 'PgUp';
    case 'PageDown':
      return 'PgDn';
    case 'Backspace':
      return '⌫';
    case 'Enter':
      return 'Enter';
    case 'Escape':
      return 'Esc';
    case 'Tab':
      return 'Tab';
    case '/':
      return '/';
    case ',':
      return ',';
    case '[':
      return '[';
    case ']':
      return ']';
    case '=':
      return '=';
    case '-':
      return '-';
    case '`':
      return '`';
    case '+':
      return '+';
    default:
      if (key.length == 1) {
        return key.toUpperCase();
      }
      return key;
  }
}
