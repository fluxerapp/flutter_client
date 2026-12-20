import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';

void main() {
  Set<KeybindAction> actions({bool tabs = false, bool accounts = false}) =>
      buildDefaultKeybinds(
        tabs: tabs,
        accounts: accounts,
      ).map((DefaultKeybind entry) => entry.action).toSet();

  test('tabs and several accounts bring their own shortcuts', () {
    expect(actions(), isNot(contains(KeybindAction.tabsNew)));
    expect(actions(), isNot(contains(KeybindAction.tabsToggleAccountBar)));
    expect(actions(tabs: true), contains(KeybindAction.tabsMoveLeft));
    expect(
      actions(tabs: true),
      isNot(contains(KeybindAction.tabsToggleAccountBar)),
    );
    expect(
      actions(accounts: true),
      contains(KeybindAction.tabsToggleAccountBar),
    );
    expect(actions(accounts: true), isNot(contains(KeybindAction.tabsNew)));
  });

  test('account and tab numbers never share a shortcut', () {
    for (final bool apple in <bool>[true, false]) {
      for (final bool accounts in <bool>[true, false]) {
        Set<String> digits(Iterable<DefaultKeybind> entries) => <String>{
          for (final DefaultKeybind entry in entries)
            if (entry.combo case final KeybindCombo combo
                when combo.code?.startsWith('Digit') ?? false)
              <Object?>[
                combo.code,
                combo.ctrl || (!apple && combo.ctrlOrMeta),
                apple && combo.ctrlOrMeta,
                combo.alt,
                combo.shift,
              ].join(' '),
        };
        expect(
          digits(buildTabKeybindDefaults()).intersection(
            digits(
              buildAccountKeybindDefaults(
                applePlatform: apple,
                tabs: true,
                accounts: accounts,
              ),
            ),
          ),
          isEmpty,
        );
      }
    }
  });
}
