import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const double _kTagFontSize = 10;
const double _kTagMinHeight = 15;
const double _kTagPaddingHorizontal = 5.6;
const double _kTagPaddingVertical = 2;
const double _kTagRadius = 4;

class FluxerUserTag extends StatelessWidget {
  const FluxerUserTag({required this.isSystem, this.label, super.key});

  final bool isSystem;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String label =
        this.label ?? (isSystem ? l10n.userTagSystem : l10n.userTagBot);
    final colors = context.colors;
    final double capHeight =
        MediaQuery.textScalerOf(context).scale(_kTagFontSize) *
        FluxerFonts.sansCapHeight;
    final double height = math.max(
      _kTagMinHeight,
      capHeight + 2 * _kTagPaddingVertical,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.brandPrimary,
        borderRadius: BorderRadius.circular(_kTagRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: _kTagPaddingHorizontal),
        child: SizedBox(
          height: height,
          child: Baseline(
            baseline: (height + capHeight) / 2,
            baselineType: TextBaseline.alphabetic,
            child: Text(
              label.toUpperCase(),
              style: context.textStyles.smallText.copyWith(
                color: colors.brandPrimaryFill,
                fontSize: _kTagFontSize,
                fontWeight: FontWeight.w600,
              ),
              softWrap: false,
            ),
          ),
        ),
      ),
    );
  }
}
