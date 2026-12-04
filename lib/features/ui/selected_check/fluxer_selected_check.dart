import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FluxerSelectedCheck extends StatelessWidget {
  const FluxerSelectedCheck({
    this.size = 22,
    this.borderColor,
    this.semanticLabel,
    super.key,
  });

  final double size;
  final Color? borderColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Color? ring = borderColor;
    final Widget check = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.brandPrimary,
        border: ring == null ? null : Border.all(color: ring, width: 2),
      ),
      alignment: Alignment.center,
      child: PhosphorIcon(
        PhosphorIconsBold.check,
        size: size * 0.58,
        color: colors.brandPrimaryFill,
      ),
    );
    final String? label = semanticLabel;
    if (label == null) {
      return ExcludeSemantics(child: check);
    }
    return Semantics(
      label: label,
      image: true,
      child: ExcludeSemantics(child: check),
    );
  }
}
