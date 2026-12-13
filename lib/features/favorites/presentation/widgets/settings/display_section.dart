import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_format.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/providers/default_keybinds_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/ui/keybind_hint/fluxer_keybind_hint.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_section.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class FavoritesDisplaySection extends ConsumerWidget {
  const FavoritesDisplaySection({required this.isFirst, super.key});

  static const double _kBodyGap = 16;

  final bool isFirst;

  List<String> _shortcut(WidgetRef ref) {
    final KeybindPreferencesState preferences = ref.watch(
      keybindPreferencesProvider,
    );
    for (final DefaultKeybind entry in resolveEffectiveKeybinds(
      defaults: ref.watch(defaultKeybindsProvider),
      customKeybinds: preferences.customKeybinds,
      disableBuiltinKeybinds: preferences.disableBuiltinKeybinds,
    )) {
      if (entry.action == KeybindAction.chatToggleSavedMedia &&
          entry.combo.key.isNotEmpty) {
        return formatKeybindComboChips(entry.combo);
      }
    }
    return const <String>[];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool suggestions = ref.watch(
      chatPreferencesProvider.select(
        (ChatPreferencesState state) => state.showMemesInExpressionAutocomplete,
      ),
    );
    final bool button = ref.watch(
      advancedPreferencesProvider.select(
        (AdvancedPreferencesState state) => state.showMemesButton,
      ),
    );
    final bool desktop =
        usesDesktopPointerUi(context) && !isTouchPrimaryInput(ref);
    final List<String> keys = desktop ? _shortcut(ref) : const <String>[];
    final List<Widget> switches = <Widget>[
      FluxerSettingsSwitchItem(
        label: l10n.favoriteItemsShowInSuggestions,
        description: l10n.favoriteItemsShowInSuggestionsText,
        value: suggestions,
        onChanged: (bool value) => ref
            .read(chatPreferencesProvider.notifier)
            .setShowMemesInExpressionAutocomplete(value: value),
      ),
      FluxerSettingsSwitchItem(
        label: l10n.favoriteItemsShowButton,
        description: l10n.favoriteItemsShowButtonText,
        value: button,
        onChanged: (bool value) => ref
            .read(advancedPreferencesProvider.notifier)
            .setShowMemesButton(value: value),
      ),
    ];
    return FluxerSettingsSection(
      sectionId: 'favorites-picker',
      title: l10n.messagesMediaDisplayGroupTitle,
      isFirst: isFirst,
      children: desktop
          ? <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: _kBodyGap,
                children: <Widget>[
                  ...switches,
                  if (keys.isNotEmpty) _ShortcutRow(keys: keys),
                ],
              ),
            ]
          : switches,
    );
  }
}

class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({required this.keys});

  final List<String> keys;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return MergeSemantics(
      child: Row(
        spacing: context.layout.s3,
        children: <Widget>[
          Expanded(
            child: Text(
              l10n.favoriteItemsOpenFavorites,
              style: context.textStyles.bodyMedium.copyWith(
                color: context.colors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                height: 20 / 14,
              ),
            ),
          ),
          FluxerKeybindHint(keys: keys),
        ],
      ),
    );
  }
}
