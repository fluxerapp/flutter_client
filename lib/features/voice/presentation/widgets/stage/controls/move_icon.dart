import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageMoveIcon extends StatelessWidget {
  const VoiceStageMoveIcon({
    required this.up,
    this.size = _kIconSize,
    this.color,
    super.key,
  });

  final bool up;
  final double size;
  final Color? color;

  static const double _kIconSize = 20;
  static const double _kArrowSize = 11;
  static const double _kArrowBottom = -3;
  static const double _kArrowEnd = -6;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Icon(PhosphorIconsFill.user, size: size, color: color),
            PositionedDirectional(
              bottom: _kArrowBottom,
              end: _kArrowEnd,
              child: Icon(
                up ? PhosphorIconsBold.arrowUp : PhosphorIconsBold.arrowDown,
                size: _kArrowSize,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
