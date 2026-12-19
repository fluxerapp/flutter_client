import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_format.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/default_chips.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/options_button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/row_menus.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_custom_keybinds_section.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class DefaultShortcutsList extends ConsumerWidget {
  const DefaultShortcutsList({required this.searchQuery, super.key});

  final String searchQuery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    ref.watch(keybindPreferencesProvider);
    final String normalized = searchQuery.trim().toLowerCase();
    final List<ShortcutSectionRows> sections = groupShortcutRowsBySection(
      visibleDefaultKeybinds(
        favorites: ref.watch(favoritesEnabledProvider),
        tabs: ref.watch(accountTabsEnabledProvider),
      ).where((DefaultKeybind entry) {
        if (normalized.isEmpty) {
          return true;
        }
        final String label = keybindActionLabel(
          l10n,
          entry.action,
          favorites: ref.watch(favoritesEnabledProvider),
        ).toLowerCase();
        return label.contains(normalized) ||
            formatDefaultKeybindChips(
              combo: entry.combo,
              displayKind: entry.defaultsShortcutDisplayKind,
            ).any((String chip) => chip.toLowerCase().contains(normalized));
      }),
    );

    if (sections.isEmpty) {
      if (normalized.isEmpty) {
        return const SizedBox.shrink();
      }
      return _ShortcutsEmptyState(message: l10n.keybindsNoDefaultsMatch);
    }

    final layout = context.layout;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int i = 0; i < sections.length; i++) ...<Widget>[
          _ShortcutsSectionCard(
            title: keybindSectionLabel(l10n, sections[i].section),
            rows: sections[i].rows,
            l10n: l10n,
          ),
          if (i < sections.length - 1) SizedBox(height: layout.s4),
        ],
      ],
    );
  }
}

class _ShortcutsEmptyState extends StatelessWidget {
  const _ShortcutsEmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.layout.s4),
      child: Center(
        child: Text(
          message,
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textTertiary,
          ),
        ),
      ),
    );
  }
}

class _ShortcutsSectionCard extends StatelessWidget {
  const _ShortcutsSectionCard({
    required this.title,
    required this.rows,
    required this.l10n,
  });

  final String title;
  final List<List<DefaultKeybind>> rows;
  final FluxerLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: textStyles.bodySmall.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: layout.s2),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.backgroundTextarea,
            border: Border.all(color: colors.backgroundModifierAccent),
            borderRadius: layout.radiusLg,
          ),
          child: ClipRRect(
            borderRadius: layout.radiusLg,
            child: Column(
              children: <Widget>[
                for (int i = 0; i < rows.length; i++)
                  _ShortcutRow(
                    entries: rows[i],
                    l10n: l10n,
                    showDivider: i < rows.length - 1,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ShortcutRow extends ConsumerWidget {
  const _ShortcutRow({
    required this.entries,
    required this.l10n,
    required this.showDivider,
  });

  final List<DefaultKeybind> entries;
  final FluxerLocalizations l10n;
  final bool showDivider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final DefaultKeybind primary = entries.first;
    final KeybindPreferencesState preferences = ref.watch(
      keybindPreferencesProvider,
    );
    final bool assignable = entries.any(
      (DefaultKeybind entry) => !entry.informationalOnly,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: colors.backgroundModifierAccent))
            : null,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: layout.s3,
            vertical: layout.s2,
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  keybindActionLabel(
                    l10n,
                    primary.action,
                    favorites: ref.watch(favoritesEnabledProvider),
                  ),
                  style: textStyles.bodySmall.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: layout.s3),
              Flexible(
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: layout.s3,
                  runSpacing: layout.s1,
                  children: <Widget>[
                    for (final DefaultKeybind entry in entries)
                      DefaultShortcutChipList(
                        chips: formatDefaultKeybindChips(
                          combo: entry.combo,
                          displayKind: entry.defaultsShortcutDisplayKind,
                        ),
                        overridden: preferences.hasActiveCustom(entry.action),
                        disabled:
                            preferences.disableBuiltinKeybinds ||
                            preferences.isBuiltinDisabled(entry.action),
                      ),
                  ],
                ),
              ),
              SizedBox(width: layout.s1),
              if (assignable)
                KeybindOptionsButton(
                  semanticLabel: l10n.keybindsMoreOptions,
                  onOpen: (Offset position) => showDefaultShortcutRowMenu(
                    context,
                    ref,
                    position: position,
                    entries: entries,
                  ),
                )
              else
                const SizedBox(width: kKeybindOptionsButtonSize),
            ],
          ),
        ),
      ),
    );
  }
}

class UserShortcuts extends StatefulWidget {
  const UserShortcuts({this.scrollController, super.key});

  final ScrollController? scrollController;

  @override
  State<UserShortcuts> createState() => _UserShortcutsState();
}

class _UserShortcutsState extends State<UserShortcuts> {
  late final TextEditingController _searchController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: settingsScrollPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          PickerSearchInput.inline(
            controller: _searchController,
            hintText: l10n.keybindsSearchShortcuts,
          ),
          SizedBox(height: layout.s4),
          UserCustomKeybindsSection(searchQuery: _searchQuery),
          SizedBox(height: layout.s4),
          DefaultShortcutsList(searchQuery: _searchQuery),
        ],
      ),
    );
  }
}
