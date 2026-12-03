import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageMoveIcon extends StatelessWidget {
  const VoiceStageMoveIcon({required this.up, super.key});

  final bool up;

  static const double _kIconSize = 20;
  static const double _kArrowSize = 11;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: _kIconSize,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            const Icon(PhosphorIconsFill.user, size: _kIconSize),
            PositionedDirectional(
              bottom: -3,
              end: -6,
              child: Icon(
                up ? PhosphorIconsBold.arrowUp : PhosphorIconsBold.arrowDown,
                size: _kArrowSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
