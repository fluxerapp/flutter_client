import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/suggestion_section.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/channel_row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/date_row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/filter_row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/history_row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/user_row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/value_row.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class HeaderSearchSuggestionOption extends StatefulWidget {
  const HeaderSearchSuggestionOption({
    required this.entry,
    required this.isSelected,
    required this.touchPrimary,
    required this.onTap,
    required this.onHover,
    super.key,
  });

  final HeaderSearchSuggestion entry;
  final bool isSelected;
  final bool touchPrimary;
  final VoidCallback onTap;
  final VoidCallback onHover;

  @override
  State<HeaderSearchSuggestionOption> createState() =>
      _HeaderSearchSuggestionOptionState();
}

class _HeaderSearchSuggestionOptionState
    extends State<HeaderSearchSuggestionOption> {
  bool _hovered = false;

  Widget _content(Color textColor, Color mutedColor) {
    final HeaderSearchSuggestion entry = widget.entry;
    return switch (entry.section) {
      SearchSuggestionSection.filters => HeaderSearchFilterRow(
        syntaxLabel: entry.label,
        description: entry.subtitle,
        textColor: textColor,
        mutedColor: mutedColor,
      ),
      SearchSuggestionSection.filterValues => HeaderSearchValueRow(
        label: entry.label,
        description: entry.subtitle,
        isDefault: entry.isDefault,
        textColor: textColor,
        mutedColor: mutedColor,
      ),
      SearchSuggestionSection.history => HeaderSearchHistoryRow(
        label: entry.label,
        mutedColor: mutedColor,
      ),
      SearchSuggestionSection.users => HeaderSearchUserRow(
        entry: entry,
        textColor: textColor,
        mutedColor: mutedColor,
      ),
      SearchSuggestionSection.channels => HeaderSearchChannelRow(
        label: entry.label,
        type: entry.channelType,
        textColor: textColor,
        mutedColor: mutedColor,
      ),
      SearchSuggestionSection.dates => HeaderSearchDateRow(
        label: entry.label,
        textColor: textColor,
        mutedColor: mutedColor,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final HeaderSearchSuggestion entry = widget.entry;
    final bool isActive = widget.isSelected || _hovered;
    final Color textColor = widget.isSelected
        ? context.colors.surfaceInteractiveSelectedColor
        : context.colors.textPrimary;
    final Color mutedColor = widget.isSelected
        ? context.colors.surfaceInteractiveSelectedColor.withValues(alpha: 0.7)
        : context.colors.textPrimaryMuted;
    final String? subtitle = entry.subtitle;
    return Semantics(
      button: true,
      selected: widget.isSelected,
      focused: widget.isSelected,
      label: subtitle == null || subtitle.isEmpty
          ? entry.label
          : '${entry.label}, $subtitle',
      excludeSemantics: true,
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) {
          setState(() => _hovered = true);
          widget.onHover();
        },
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: widget.isSelected
              ? context.colors.surfaceInteractiveSelectedBg
              : Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            hoverColor: context.colors.surfaceInteractiveHoverBg,
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 8,
                vertical: widget.touchPrimary ? 6 : 3,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(child: _content(textColor, mutedColor)),
                  PhosphorIcon(
                    PhosphorIconsBold.plus,
                    size: 14,
                    color: isActive ? textColor : context.colors.textTertiary,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
