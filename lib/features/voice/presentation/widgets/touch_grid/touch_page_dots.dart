import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceTouchPageDots extends StatelessWidget {
  const VoiceTouchPageDots({
    required this.pageCount,
    required this.currentPage,
    this.onPageRequested,
    super.key,
  });

  final int pageCount;
  final int currentPage;
  final ValueChanged<int>? onPageRequested;

  static const double _kActiveSize = 8;
  static const double _kSize = 6;
  static const double _kGap = 6;
  static const double _kInactiveOpacity = 0.55;
  static const Duration _kDuration = Duration(milliseconds: 180);

  @override
  Widget build(BuildContext context) {
    if (pageCount <= 1) {
      return const SizedBox.shrink();
    }
    final int activePage = currentPage.clamp(0, pageCount - 1);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ValueChanged<int>? onPageRequested = this.onPageRequested;
    final bool canGoNext = activePage < pageCount - 1;
    final bool canGoPrevious = activePage > 0;
    return Semantics(
      slider: onPageRequested != null,
      label: l10n.voiceA11yPages,
      value: l10n.voiceA11yPageOf(activePage + 1, pageCount),
      increasedValue: canGoNext
          ? l10n.voiceA11yPageOf(activePage + 2, pageCount)
          : null,
      decreasedValue: canGoPrevious
          ? l10n.voiceA11yPageOf(activePage, pageCount)
          : null,
      onIncrease: onPageRequested != null && canGoNext
          ? () => onPageRequested(activePage + 1)
          : null,
      onDecrease: onPageRequested != null && canGoPrevious
          ? () => onPageRequested(activePage - 1)
          : null,
      excludeSemantics: true,
      child: Padding(
        padding: EdgeInsets.only(
          top: context.layout.s2,
          bottom: context.layout.s1,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: _kGap,
          children: <Widget>[
            for (int i = 0; i < pageCount; i++)
              AnimatedContainer(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : _kDuration,
                width: i == activePage ? _kActiveSize : _kSize,
                height: i == activePage ? _kActiveSize : _kSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == activePage
                      ? context.colors.textPrimary
                      : context.colors.textSecondary.withValues(
                          alpha: _kInactiveOpacity,
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
