import 'dart:ui' show clampDouble;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class ShellSidebarCorner extends StatelessWidget {
  const ShellSidebarCorner({required this.child, super.key});

  static const double _kMinRadius = 8;
  static const double _kMaxRadius = 14;
  static const double _kViewportWidthFraction = 0.012;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double radius = clampDouble(
      MediaQuery.sizeOf(context).width * _kViewportWidthFraction,
      _kMinRadius,
      _kMaxRadius,
    );
    final BorderRadiusDirectional borderRadius = BorderRadiusDirectional.only(
      topStart: Radius.circular(radius),
    );
    return ColoredBox(
      color: context.colors.serverSidebarBackground,
      child: Container(
        foregroundDecoration: BoxDecoration(
          borderRadius: borderRadius,
          border: BorderDirectional(
            start: BorderSide(color: context.colors.borderColor),
          ),
        ),
        child: ClipRRect(borderRadius: borderRadius, child: child),
      ),
    );
  }
}
