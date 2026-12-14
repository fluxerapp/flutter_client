import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/typing_avatar_layout.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart' show NumberFormat;

class TypingAvatarOverflowBadge extends StatelessWidget {
  const TypingAvatarOverflowBadge({
    required this.hiddenCount,
    required this.height,
    required this.outlineWidth,
    required this.outlineColor,
    super.key,
  });

  static const double kWidth = 22;
  static const double _kFontSize = 9;
  static const double _kTextMix = 0.18;

  final int hiddenCount;
  final double height;
  final double outlineWidth;
  final Color outlineColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final String locale = Localizations.localeOf(context).toLanguageTag();
    final String count = NumberFormat.decimalPattern(
      locale,
    ).format(math.min(hiddenCount, TypingAvatarLayout.kOverflowCap));
    final BorderRadius radius = BorderRadius.circular(height);
    return DecoratedBox(
      decoration: BoxDecoration(color: outlineColor, borderRadius: radius),
      child: Padding(
        padding: EdgeInsets.all(outlineWidth),
        child: Container(
          width: kWidth,
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color.lerp(outlineColor, colors.textPrimary, _kTextMix),
            borderRadius: radius,
          ),
          child: Text(
            '+$count',
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            textScaler: TextScaler.noScaling,
            style: context.textStyles.timestamp.copyWith(
              color: colors.textPrimary,
              fontSize: _kFontSize,
              fontWeight: FontWeight.w700,
              height: height / _kFontSize,
              fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
              shadows: const <Shadow>[],
            ),
          ),
        ),
      ),
    );
  }
}
