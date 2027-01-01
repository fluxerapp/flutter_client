import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class CallFailureCallout extends StatelessWidget {
  const CallFailureCallout({
    required this.advice,
    required this.action,
    super.key,
  });

  static const double _kIconSize = 20;
  static const double _kFontSize = 13;
  static const double _kMaxTextWidth = 256;
  static const double _kFill = 0.08;
  static const double _kBorder = 0.22;

  final String advice;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final Color danger = context.colors.statusDanger;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: layout.s3, vertical: layout.s2),
      decoration: BoxDecoration(
        color: fluxerCssColorMix(danger, Colors.transparent, _kFill),
        border: Border.all(
          color: fluxerCssColorMix(danger, Colors.transparent, _kBorder),
        ),
        borderRadius: FluxerBottomSheet.isInSheet(context)
            ? layout.radiusXl
            : layout.radiusMd,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: layout.s2,
        children: <Widget>[
          PhosphorIcon(
            PhosphorIconsFill.warningCircle,
            size: _kIconSize,
            color: danger,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _kMaxTextWidth),
            child: Text(
              advice,
              textAlign: TextAlign.center,
              style: context.textStyles.bodySmall.copyWith(
                fontSize: _kFontSize,
                height: 18 / _kFontSize,
                color: context.colors.textPrimary,
              ),
            ),
          ),
          action,
        ],
      ),
    );
  }
}
