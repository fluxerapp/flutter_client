import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreCard extends StatelessWidget {
  const PremiumStoreCard({
    required this.child,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  static const double kRadius = 16;

  final Widget child;
  final EdgeInsetsGeometry padding;

  static Color surfaceColor(BuildContext context) {
    final colors = context.colors;
    return Theme.of(context).brightness == Brightness.light
        ? colors.backgroundSecondaryLighter
        : colors.backgroundSecondary;
  }

  @override
  Widget build(BuildContext context) {
    const BorderRadius radius = BorderRadius.all(Radius.circular(kRadius));
    return DecoratedBox(
      decoration: BoxDecoration(
        color: surfaceColor(context),
        borderRadius: radius,
      ),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          border: Border.all(color: context.colors.backgroundModifierAccent),
          borderRadius: radius,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
