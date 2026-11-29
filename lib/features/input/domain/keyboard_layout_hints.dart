import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

@immutable
class KeyboardLayoutHints {
  const KeyboardLayoutHints({this.hasDirectSlashKey, this.quoteKey});

  final bool? hasDirectSlashKey;
  final String? quoteKey;

  static final ValueNotifier<KeyboardLayoutHints> current =
      ValueNotifier<KeyboardLayoutHints>(const KeyboardLayoutHints());

  KeyboardLayoutHints copyWith({bool? hasDirectSlashKey, String? quoteKey}) {
    return KeyboardLayoutHints(
      hasDirectSlashKey: hasDirectSlashKey ?? this.hasDirectSlashKey,
      quoteKey: quoteKey ?? this.quoteKey,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'hasDirectSlashKey': ?hasDirectSlashKey,
    'quoteKey': ?quoteKey,
  };

  factory KeyboardLayoutHints.fromJson(Object? json) {
    if (json is! Map) {
      return const KeyboardLayoutHints();
    }
    final Object? slash = json['hasDirectSlashKey'];
    final Object? quote = json['quoteKey'];
    return KeyboardLayoutHints(
      hasDirectSlashKey: slash is bool ? slash : null,
      quoteKey: quote is String && _isPrintableKey(quote) ? quote : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is KeyboardLayoutHints &&
      other.hasDirectSlashKey == hasDirectSlashKey &&
      other.quoteKey == quoteKey;

  @override
  int get hashCode => Object.hash(hasDirectSlashKey, quoteKey);
}

bool _isPrintableKey(String value) {
  if (value.isEmpty || value.runes.length != 1) {
    return false;
  }
  final int rune = value.runes.first;
  return rune >= 32 && rune != 127;
}

KeyboardLayoutHints observeKeyboardLayoutEvent(
  KeyboardLayoutHints hints,
  KeyEvent event,
) {
  if (event is! KeyDownEvent) {
    return hints;
  }
  final String? character = event.character;
  if (character == null || !_isPrintableKey(character)) {
    return hints;
  }
  final HardwareKeyboard keyboard = HardwareKeyboard.instance;
  final bool commandHeld = keyboard.isControlPressed || keyboard.isMetaPressed;
  KeyboardLayoutHints next = hints;
  if (character == '/' &&
      event.physicalKey != PhysicalKeyboardKey.numpadDivide &&
      !commandHeld) {
    final bool direct = !keyboard.isShiftPressed && !keyboard.isAltPressed;
    if (direct) {
      next = next.copyWith(hasDirectSlashKey: true);
    } else if (next.hasDirectSlashKey != true) {
      next = next.copyWith(hasDirectSlashKey: false);
    }
  }
  if (event.physicalKey == PhysicalKeyboardKey.quote &&
      !commandHeld &&
      !keyboard.isShiftPressed &&
      !keyboard.isAltPressed) {
    next = next.copyWith(quoteKey: character);
  }
  return next;
}
