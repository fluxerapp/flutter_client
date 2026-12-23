import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/preview/fluxer_widget_preview.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class FluxerTextButton extends StatelessWidget {
  const FluxerTextButton({required this.label, this.onPressed, super.key});

  final String label;
  final VoidCallback? onPressed;

  static const double _kTouchHeight = 44;
  static const double _kRadius = 4;

  Widget _buildLabel(BuildContext context, {bool hovered = false}) {
    final Color color = onPressed == null
        ? context.colors.textTertiary
        : context.colors.textLink;
    final Widget text = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: context.textStyles.bodySmall.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
          height: 20 / 14,
          decoration: hovered ? TextDecoration.underline : TextDecoration.none,
          decorationColor: color,
        ),
      ),
    );
    if (usesDesktopPointerUi(context)) {
      return text;
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kTouchHeight),
      child: Center(widthFactor: 1, heightFactor: 1, child: text),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (onPressed == null) {
      return Semantics(
        container: true,
        button: true,
        enabled: false,
        label: label,
        excludeSemantics: true,
        child: _buildLabel(context),
      );
    }
    return FluxerTappable(
      onTap: onPressed,
      semanticLabel: label,
      excludeChildSemantics: true,
      focusRingRadius: BorderRadius.circular(_kRadius),
      builder: (BuildContext context, Set<WidgetState> states) =>
          _buildLabel(context, hovered: states.contains(WidgetState.hovered)),
    );
  }
}

@FluxerWidgetPreview(name: 'Default', group: 'FluxerTextButton')
Widget fluxerTextButtonPreview() {
  return FluxerTextButton(label: 'Send a new code', onPressed: () {});
}

@FluxerWidgetPreview(name: 'Disabled', group: 'FluxerTextButton')
Widget fluxerTextButtonDisabledPreview() {
  return const FluxerTextButton(label: 'Send a new code in 24s');
}
