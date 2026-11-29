import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/input/domain/keyboard_layout_hints.dart';

class KeyboardLayoutHintsNotifier extends Notifier<KeyboardLayoutHints> {
  @override
  KeyboardLayoutHints build() {
    final KeyboardLayoutHints hints = KeyboardLayoutHints.fromJson(
      ref
          .read(localSettingsStoreProvider)
          .read(LocalSettingKeys.keyboardLayoutHints),
    );
    KeyboardLayoutHints.current.value = hints;
    return hints;
  }

  void observe(KeyEvent event) {
    final KeyboardLayoutHints next = observeKeyboardLayoutEvent(state, event);
    if (next == state) {
      return;
    }
    state = next;
    KeyboardLayoutHints.current.value = next;
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.keyboardLayoutHints, next.toJson());
  }
}

final NotifierProvider<KeyboardLayoutHintsNotifier, KeyboardLayoutHints>
keyboardLayoutHintsProvider =
    NotifierProvider<KeyboardLayoutHintsNotifier, KeyboardLayoutHints>(
      KeyboardLayoutHintsNotifier.new,
    );
