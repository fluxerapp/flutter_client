import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class QuickSwitcherResultsEmptyState extends StatelessWidget {
  const QuickSwitcherResultsEmptyState({
    required this.hasQuery,
    required this.otherAccounts,
    this.bottomPadding = _kDesktopBottomPadding,
    super.key,
  });

  static const double _kDesktopBottomPadding = 24;
  static const double kSheetBottomPadding = 48;
  static const double _kHorizontalPadding = 24;
  static const double _kIconSize = 24;
  static const double _kIconPadding = 12;
  static const double _kIconGap = 8;
  static const double _kGap = 4;
  static const double _kHintMaxWidth = 384;

  final bool hasQuery;
  final bool otherAccounts;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String title = hasQuery
        ? l10n.quickSwitcherNoMatchesFound
        : otherAccounts
        ? l10n.quickSwitcherNoOtherAccounts
        : l10n.quickSwitcherRecentChannelsEmpty;
    final String? hint = hasQuery && !otherAccounts
        ? l10n.quickSwitcherEmptyHint
        : null;
    return Semantics(
      container: true,
      liveRegion: true,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          _kHorizontalPadding,
          0,
          _kHorizontalPadding,
          bottomPadding,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ExcludeSemantics(
                child: Container(
                  padding: const EdgeInsets.all(_kIconPadding),
                  decoration: BoxDecoration(
                    color: colors.backgroundModifierHover,
                    shape: BoxShape.circle,
                  ),
                  child: PhosphorIcon(
                    PhosphorIconsBold.magnifyingGlass,
                    size: _kIconSize,
                    color: colors.textPrimaryMuted,
                  ),
                ),
              ),
              const SizedBox(height: _kIconGap + _kGap),
              Text(
                title,
                textAlign: TextAlign.center,
                style: textStyles.label.copyWith(
                  fontSize: 14,
                  height: 20 / 14,
                  fontWeight: FontWeight.w600,
                  color: colors.textSecondary,
                ),
              ),
              if (hint != null) ...<Widget>[
                const SizedBox(height: _kGap),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: _kHintMaxWidth),
                  child: Text(
                    hint,
                    textAlign: TextAlign.center,
                    style: textStyles.timestamp.copyWith(
                      fontSize: 12,
                      height: 16 / 12,
                      fontWeight: FontWeight.w400,
                      color: colors.textPrimaryMuted,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
