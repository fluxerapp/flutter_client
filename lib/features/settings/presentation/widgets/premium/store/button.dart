import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStoreButton extends StatefulWidget {
  const PremiumStoreButton({
    required this.label,
    required this.primary,
    required this.onPressed,
    this.isLoading = false,
    this.directional = false,
    this.detail,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final bool primary;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool directional;
  final String? detail;
  final String? semanticLabel;

  @override
  State<PremiumStoreButton> createState() => _PremiumStoreButtonState();
}

class _PremiumStoreButtonState extends State<PremiumStoreButton> {
  static const double _kLift = 1;
  static const double _kPress = 3;
  static const double _kLedge = 4;
  static const double _kMinHeight = 48;
  static const double _kRadius = 12;
  static const Duration _kTime = Duration(milliseconds: 220);
  static const Duration _kPressTime = Duration(milliseconds: 90);
  static const Cubic _kEase = Cubic(0.22, 1, 0.36, 1);

  bool _pressed = false;
  bool _hovered = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool disabled = widget.onPressed == null;
    final bool busy = widget.isLoading;
    final bool idle = disabled || busy;
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    final colors = context.colors;
    final PremiumPagePalette palette = PremiumStorePageScope.paletteOf(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color face = widget.primary
        ? palette.buttonFace
        : colors.backgroundTertiary;
    final Color ledgeColor = widget.primary
        ? palette.buttonLedge
        : fluxerCssColorMixOklab(
            colors.backgroundTertiary,
            light ? colors.textPrimary : colors.backgroundPrimary,
            light ? 0.82 : 0.3,
          );
    final Color ink = widget.primary ? palette.buttonInk : colors.textPrimary;

    double depth = _kLedge;
    double translateY = 0;
    if (!idle && !reduceMotion) {
      if (_pressed) {
        depth -= _kPress;
        translateY = _kPress;
      } else if (_hovered) {
        depth += _kLift;
        translateY = -_kLift;
      }
    }

    final String? detail = widget.detail;
    final TextStyle labelStyle = context.textStyles.display.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: ink,
    );

    return Semantics(
      button: true,
      enabled: !idle,
      label: widget.semanticLabel ?? widget.label,
      excludeSemantics: true,
      onTap: idle ? null : widget.onPressed,
      child: Opacity(
        opacity: idle ? 0.6 : 1,
        child: MouseRegion(
          cursor: idle
              ? SystemMouseCursors.forbidden
              : SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() {
            _hovered = false;
            _pressed = false;
          }),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: idle ? null : (_) => _setPressed(true),
            onTapUp: idle ? null : (_) => _setPressed(false),
            onTapCancel: idle ? null : () => _setPressed(false),
            onTap: idle ? null : widget.onPressed,
            child: Padding(
              padding: const EdgeInsets.only(bottom: _kLedge),
              child: AnimatedContainer(
                duration: _pressed ? _kPressTime : _kTime,
                curve: _kEase,
                transform: Matrix4.translationValues(0, translateY, 0),
                constraints: const BoxConstraints(minHeight: _kMinHeight),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: face,
                  borderRadius: BorderRadius.circular(_kRadius),
                  boxShadow: [
                    BoxShadow(color: ledgeColor, offset: Offset(0, depth)),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: detail == null
                          ? Text(
                              widget.label,
                              textAlign: TextAlign.center,
                              style: labelStyle,
                            )
                          : Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  widget.label,
                                  textAlign: TextAlign.center,
                                  style: labelStyle,
                                ),
                                Text(
                                  detail,
                                  textAlign: TextAlign.center,
                                  style: labelStyle.copyWith(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: ink.withValues(alpha: 0.8),
                                  ),
                                ),
                              ],
                            ),
                    ),
                    if (busy) ...[
                      const SizedBox(width: 8),
                      FluxerLoadingSpinner(
                        size: FluxerLoadingSpinnerSize.small,
                        color: ink,
                      ),
                    ] else if (widget.directional) ...[
                      const SizedBox(width: 8),
                      PhosphorIcon(
                        PhosphorIconsBold.arrowRight,
                        size: 16,
                        color: ink,
                        textDirection: Directionality.of(context),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
