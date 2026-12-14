import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/help_anchor.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/copies_status.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_value_row.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesCopiesMobileBody extends ConsumerWidget {
  const FavoritesCopiesMobileBody({
    required this.state,
    required this.label,
    required this.description,
    required this.showHelp,
    super.key,
  });

  static const double _kStatusIconSize = 16;
  static const double _kNoteFontSize = 13;
  static const double _kNoteLineHeight = 18;

  final FavoritesCopiesState state;
  final String label;
  final String description;
  final bool showHelp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final FavoritesCopiesNotifier notifier = ref.read(
      favoritesCopiesProvider.notifier,
    );
    final bool enabled = state.enabled;
    final bool upToDate = state.phase == FavoritesCopiesPhase.upToDate;
    final List<FavoritesCopiesFact> facts = favoritesCopiesFacts(l10n, state);
    final TextStyle noteStyle = context.textStyles.bodySmall.copyWith(
      color: colors.textSecondary,
      fontSize: _kNoteFontSize,
      height: _kNoteLineHeight / _kNoteFontSize,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: layout.s3,
      children: <Widget>[
        FluxerSettingsSwitchGroup(
          children: <Widget>[
            FluxerSettingsSwitchItem(
              label: label,
              description: description,
              value: enabled,
              onChanged: notifier.setEnabled,
            ),
            if (enabled && state.phase != FavoritesCopiesPhase.error)
              FluxerBottomSheetMenuItem(
                icon: state.paused
                    ? PhosphorIconsFill.play
                    : PhosphorIconsFill.pause,
                label: state.paused
                    ? l10n.favoriteItemsCopiesResume
                    : l10n.favoriteItemsCopiesPause,
                onTap: () => notifier.setPaused(!state.paused),
              ),
            if (enabled && state.canUseFolders)
              FluxerBottomSheetMenuItem(
                icon: PhosphorIconsFill.folderOpen,
                label: l10n.favoriteItemsChooseFolder,
                hint: state.folder,
                onTap: () => unawaited(
                  notifier.chooseFolder(l10n.favoriteItemsChooseFolder),
                ),
              ),
          ],
        ),
        if (enabled) ...<Widget>[
          FluxerMenuGroup(
            children: <Widget>[
              for (final (int index, FavoritesCopiesFact fact) in facts.indexed)
                FluxerSettingsValueRow(
                  label: fact.label,
                  value: fact.value,
                  valueColor: index == 0 && upToDate
                      ? colors.textPositive
                      : null,
                  valueIcon: index == 0
                      ? PhosphorIcon(
                          favoritesCopiesStatusIcon(state.phase),
                          size: _kStatusIconSize,
                          color: upToDate
                              ? colors.textPositive
                              : colors.textPrimaryMuted,
                        )
                      : null,
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: layout.groupRowInset),
            child: Text.rich(
              TextSpan(
                style: noteStyle,
                children: <InlineSpan>[
                  TextSpan(
                    text: state.phone
                        ? l10n.favoriteItemsCopiesRemovedNotePhone
                        : l10n.favoriteItemsCopiesRemovedNote,
                  ),
                  if (showHelp) ...<InlineSpan>[
                    const TextSpan(text: ' '),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: FluxerTextLink(
                        text: l10n.favoriteItemsLearnMore,
                        url: favoritesHelpUrl(FavoritesHelpAnchor.copies),
                        style: noteStyle.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
