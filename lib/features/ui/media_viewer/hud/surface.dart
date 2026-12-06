import 'dart:ui';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaViewerSurface extends StatelessWidget {
  const MediaViewerSurface({
    required this.size,
    required this.radius,
    required this.child,
    this.color = kBackground,
    super.key,
  });

  static const Color kBackground = Color(0x94000000);
  static const Color _kBorder = Color(0x1CFFFFFF);
  static const double _kBlur = 36;
  static const List<BoxShadow> _kShadow = <BoxShadow>[
    BoxShadow(color: Color(0x6B000000), blurRadius: 28, offset: Offset(0, 10)),
  ];

  final double size;
  final double radius;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: _kShadow,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: _kBlur, sigmaY: _kBlur),
          child: AnimatedContainer(
            duration: context.motion.normal,
            curve: Curves.ease,
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              borderRadius: borderRadius,
              border: Border.all(color: _kBorder),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
