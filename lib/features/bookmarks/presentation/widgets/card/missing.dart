import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarkMissingContent extends StatelessWidget {
  const BookmarkMissingContent({
    required this.onRemove,
    required this.showRemove,
    super.key,
  });

  final VoidCallback onRemove;
  final bool showRemove;

  static const double _kPadding = 12;
  static const double _kGap = 10;
  static const double _kIconSize = 20;
  static const double _kFontSize = 14;
  static const double _kLineHeight = 20;
  static const double _kButtonHeight = 24;
  static const double _kButtonPadding = 8;
  static const double _kButtonFontSize = 11;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.all(_kPadding),
      child: Row(
        spacing: _kGap,
        children: <Widget>[
          ExcludeSemantics(
            child: Icon(
              PhosphorIconsDuotone.warningCircle,
              size: _kIconSize,
              color: colors.statusWarning,
            ),
          ),
          Expanded(
            child: Text(
              l10n.bookmarksLostAccess,
              style: context.textStyles.bodyMedium.copyWith(
                fontSize: _kFontSize,
                height: _kLineHeight / _kFontSize,
                color: colors.statusWarning,
              ),
            ),
          ),
          if (showRemove)
            FluxerTappable(
              semanticLabel: l10n.bookmarksRemove,
              excludeChildSemantics: true,
              focusRingRadius: context.layout.radiusSm,
              onTap: onRemove,
              builder: (BuildContext context, Set<WidgetState> states) =>
                  Container(
                    constraints: const BoxConstraints(
                      minHeight: _kButtonHeight,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: _kButtonPadding,
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.backgroundPrimary,
                      borderRadius: context.layout.radiusSm,
                    ),
                    child: Text(
                      l10n.bookmarksRemove,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: _kButtonFontSize,
                        fontWeight: FontWeight.w600,
                        color: states.contains(WidgetState.hovered)
                            ? colors.textPrimary
                            : colors.textPrimaryMuted,
                      ),
                    ),
                  ),
            ),
        ],
      ),
    );
  }
}
