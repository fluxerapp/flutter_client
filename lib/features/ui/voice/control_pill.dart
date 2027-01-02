import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceControlPill extends StatelessWidget {
  const VoiceControlPill({
    required this.child,
    this.padding = const EdgeInsets.all(4),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  static const Color _kOutline = Color(0x1FFFFFFF);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundFloating,
        borderRadius: context.layout.radiusFull,
        border: Border.all(color: _kOutline),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class VoiceControlPillButton extends StatelessWidget {
  const VoiceControlPillButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.semanticLabel,
    this.toggled,
    this.selected = false,
    this.danger = false,
    this.badge,
    super.key,
  });

  final PhosphorIconData icon;
  final String label;
  final String? semanticLabel;
  final VoidCallback? onPressed;
  final bool? toggled;
  final bool selected;
  final bool danger;
  final Widget? badge;

  static const double kSize = 48;
  static const double _kIconSize = 22;
  static const double _kPressedOpacity = 0.6;

  @override
  Widget build(BuildContext context) {
    final Color? background = danger
        ? context.colors.statusDanger
        : selected
        ? context.colors.backgroundTertiary
        : null;
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: FluxerTappable(
        semanticLabel: semanticLabel ?? label,
        toggled: toggled,
        enabled: onPressed != null,
        onTap: onPressed,
        focusRingRadius: context.layout.radiusFull,
        excludeChildSemantics: true,
        builder: (BuildContext context, Set<WidgetState> states) =>
            AnimatedOpacity(
              duration: context.motion.fast,
              opacity: states.contains(WidgetState.pressed)
                  ? _kPressedOpacity
                  : 1,
              child: AnimatedContainer(
                duration: context.motion.normal,
                width: kSize,
                height: kSize,
                decoration: BoxDecoration(
                  color: background ?? Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    Center(
                      child: PhosphorIcon(
                        icon,
                        size: _kIconSize,
                        color: danger
                            ? Colors.white
                            : context.colors.textPrimary,
                      ),
                    ),
                    ?badge,
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
