import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class InAppNotificationCard extends StatelessWidget {
  const InAppNotificationCard({
    required this.background,
    required this.child,
    this.dim = 0,
    super.key,
  });

  static const List<BoxShadow> _kShadows = <BoxShadow>[
    BoxShadow(color: Color(0x1A000000), blurRadius: 15, offset: Offset(0, 10)),
    BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
  ];

  final Color background;
  final Widget child;
  final double dim;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusXxl;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: radius,
        boxShadow: _kShadows,
      ),
      child: Stack(
        children: <Widget>[
          ClipRRect(
            borderRadius: radius,
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: dim),
              ),
              child: child,
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: radius,
                  border: Border.all(color: colors.backgroundModifierAccent),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
