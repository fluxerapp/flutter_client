import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchTabButton extends StatelessWidget {
  const ChannelSearchTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  static const double _kIndicatorHeight = 2;

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final Color color = selected
        ? colors.brandPrimaryLight
        : colors.textSecondary;
    return Semantics(
      selected: selected,
      button: true,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsetsDirectional.only(end: layout.s5),
          child: IntrinsicWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(vertical: layout.s3),
                  child: AnimatedDefaultTextStyle(
                    duration: context.motion.fast,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                    child: Text(label, maxLines: 1),
                  ),
                ),
                AnimatedContainer(
                  duration: context.motion.fast,
                  height: _kIndicatorHeight,
                  color: selected
                      ? colors.brandPrimaryLight
                      : Colors.transparent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
