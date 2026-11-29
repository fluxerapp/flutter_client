import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_format.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<List<String>> effectiveKeybindChipGroups({
  required FluxerLocalizations l10n,
  required DefaultKeybind entry,
  required KeybindPreferencesState preferences,
}) {
  final List<CustomKeybindEntry> customs = preferences.entriesFor(entry.action);
  if (customs.isEmpty) {
    final List<String> chips = formatDefaultKeybindChips(
      combo: entry.combo,
      displayKind: entry.defaultsShortcutDisplayKind,
    );
    return chips.isEmpty ? const <List<String>>[] : <List<String>>[chips];
  }
  return <List<String>>[
    for (final CustomKeybindEntry custom in customs)
      if (custom.isActive)
        if (formatCustomKeybindChips(l10n, custom.combo.toKeybindCombo())
            case final List<String> chips when chips.isNotEmpty)
          chips,
  ];
}
