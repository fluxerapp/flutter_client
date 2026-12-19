import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/input/domain/cheatsheet_section.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/section_columns.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/effective_keybind_chips.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_open_surface.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class KeyboardShortcutsCheatsheetModal {
  KeyboardShortcutsCheatsheetModal._();

  static final FluxerOpenSurface _surface = FluxerOpenSurface();

  static bool closeIfOpen() => _surface.closeIfOpen();

  static Future<void> show(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return _surface.present(
      () => FluxerModal.showBare<void>(
        context,
        semanticLabel: l10n.keybindCheatsheetTitle,
        size: FluxerModalSize.xlarge,
        builder: (BuildContext context, VoidCallback close) {
          _surface.activeClose = close;
          return const KeyboardShortcutsCheatsheetBody();
        },
      ),
    );
  }
}

class KeyboardShortcutsCheatsheetBody extends ConsumerWidget {
  const KeyboardShortcutsCheatsheetBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final KeybindPreferencesState preferences = ref.watch(
      keybindPreferencesProvider,
    );
    final bool favorites = ref.watch(favoritesEnabledProvider);
    final List<KeybindCheatsheetSectionData> sections =
        <KeybindCheatsheetSectionData>[];
    for (final ShortcutSectionRows group in groupShortcutRowsBySection(
      visibleDefaultKeybinds(
        favorites: favorites,
        tabs: ref.watch(accountTabsEnabledProvider),
      ),
    )) {
      final List<KeybindCheatsheetRowData> rows = <KeybindCheatsheetRowData>[
        for (final List<DefaultKeybind> merged in group.rows)
          ?_row(l10n, preferences, merged, favorites: favorites),
      ];
      if (rows.isNotEmpty) {
        sections.add(
          KeybindCheatsheetSectionData(
            title: keybindSectionLabel(l10n, group.section),
            rows: rows,
          ),
        );
      }
    }
    return KeybindCheatsheetSectionColumns(sections: sections);
  }

  KeybindCheatsheetRowData? _row(
    FluxerLocalizations l10n,
    KeybindPreferencesState preferences,
    List<DefaultKeybind> merged, {
    required bool favorites,
  }) {
    final List<List<String>> groups = <List<String>>[
      for (final DefaultKeybind entry in merged)
        ...effectiveKeybindChipGroups(
          l10n: l10n,
          entry: entry,
          preferences: preferences,
        ),
    ];
    if (groups.isEmpty) {
      return null;
    }
    return KeybindCheatsheetRowData(
      label: keybindActionLabel(
        l10n,
        merged.first.action,
        favorites: favorites,
      ),
      groups: groups,
    );
  }
}
