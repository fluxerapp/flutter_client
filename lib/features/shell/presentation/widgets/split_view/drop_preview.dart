import 'dart:ui' show ImageFilter;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SplitDropCard extends StatelessWidget {
  const SplitDropCard({super.key});

  static const double _kRadius = 8;
  static const double _kRing = 2;
  static const double _kBlur = 4;
  static const double _kIconSize = 28;
  static const double _kGap = 8;
  static const double _kBackgroundAlpha = 0.7;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(_kRadius);
    return IgnorePointer(
      child: ExcludeSemantics(
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: _kBlur, sigmaY: _kBlur),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                color: context.colors.backgroundSecondary.withValues(
                  alpha: _kBackgroundAlpha,
                ),
                border: Border.all(
                  color: context.colors.backgroundModifierSelected,
                  width: _kRing,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: _kGap,
                children: <Widget>[
                  PhosphorIcon(
                    PhosphorIconsFill.squareSplitHorizontal,
                    size: _kIconSize,
                    color: context.colors.textPrimaryMuted,
                  ),
                  Text(
                    FluxerLocalizations.of(context).tabsSplitOpen,
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodySmall.copyWith(
                      color: context.colors.textPrimaryMuted,
                      fontWeight: FontWeight.w500,
                    ),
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
