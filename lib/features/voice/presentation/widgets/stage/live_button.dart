import 'package:fluxer_app/core/theme/color_utils.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageLiveButton extends StatelessWidget {
  const VoiceStageLiveButton({
    required this.label,
    required this.onPressed,
    this.height = 36,
    this.minWidth,
    this.horizontalPadding = 16,
    this.radius = 8,
    this.fontSize = 14,
    this.expand = false,
    this.secondary = false,
    this.ariaDisabled = false,
    this.tooltip,
    this.semanticLabel,
    super.key,
  }) : _action = false;

  const VoiceStageLiveButton.action({
    required this.label,
    required this.onPressed,
    this.expand = false,
    this.semanticLabel,
    super.key,
  }) : height = 36,
       minWidth = _kActionMinWidth,
       horizontalPadding = 12,
       radius = 8,
       fontSize = 13,
       secondary = false,
       ariaDisabled = false,
       tooltip = null,
       _action = true;

  final String label;
  final VoidCallback? onPressed;
  final double height;
  final double? minWidth;
  final double horizontalPadding;
  final double radius;
  final double fontSize;
  final bool expand;
  final bool secondary;
  final bool ariaDisabled;
  final String? tooltip;
  final String? semanticLabel;
  final bool _action;

  static const Color _kBlack = Color(0xFF000000);
  static const Color _kWhite = Color(0xFFFFFFFF);
  static const double _kRest = 0.76;
  static const double _kHover = 0.66;
  static const double _kPressed = 0.60;
  static const double _kDisabled = 0.52;
  static const double _kDisabledTextAlpha = 0.78;
  static const double _kSecondaryDisabledOpacity = 0.5;
  static const double _kActionDisabledOpacity = 0.5;
  static const double _kActionMinWidth = 72;
  static const double _kActionBorderMix = 0.82;
  static const double _kActionHoverBorderMix = 0.84;
  static const double _kLiveLineHeight = 20;
  static const double _kActionLineHeight = 18;

  bool get _disabled => onPressed == null;

  double _mix(Set<WidgetState> states) {
    if (_disabled && !_action) {
      return _kDisabled;
    }
    if (_disabled || ariaDisabled) {
      return _kRest;
    }
    if (states.contains(WidgetState.pressed)) {
      return _kPressed;
    }
    if (states.contains(WidgetState.hovered)) {
      return _kHover;
    }
    return _kRest;
  }

  double _secondaryMix(Set<WidgetState> states) {
    if (_disabled || ariaDisabled) {
      return 1;
    }
    if (states.contains(WidgetState.pressed)) {
      return 0.84;
    }
    if (states.contains(WidgetState.hovered)) {
      return 0.9;
    }
    return 1;
  }

  Color _textColor(BuildContext context) {
    if (secondary) {
      return context.colors.buttonSecondaryText;
    }
    final Color text = ColorUtils.bestContrastColor(
      fluxerCssColorMix(
        context.colors.statusOnline,
        _kBlack,
        _kRest,
      ).toARGB32(),
    );
    return _disabled && !_action
        ? text.withValues(alpha: _kDisabledTextAlpha)
        : text;
  }

  Border? _border(Color online, Set<WidgetState> states) {
    if (!_action) {
      return null;
    }
    final bool hovered =
        !_disabled &&
        (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.pressed));
    final Color base = fluxerCssColorMix(
      online,
      _kBlack,
      hovered ? _kHover : _kRest,
    );
    return Border.all(
      color: fluxerCssColorMix(
        base,
        _kWhite,
        hovered ? _kActionHoverBorderMix : _kActionBorderMix,
      ),
    );
  }

  double get _opacity {
    if (!_disabled) {
      return 1;
    }
    if (secondary) {
      return _kSecondaryDisabledOpacity;
    }
    if (_action) {
      return _kActionDisabledOpacity;
    }
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final Color online = context.colors.statusOnline;
    final Color fill = context.colors.buttonSecondaryFill;
    final double lineHeight = _action ? _kActionLineHeight : _kLiveLineHeight;
    final Widget button = Opacity(
      opacity: _opacity,
      child: FluxerTappable(
        enabled: !_disabled,
        onTap: _disabled ? null : (ariaDisabled ? () {} : onPressed),
        semanticLabel: semanticLabel ?? label,
        excludeChildSemantics: true,
        focusRingRadius: BorderRadius.circular(radius),
        builder: (BuildContext context, Set<WidgetState> states) {
          final Widget box = AnimatedContainer(
            duration: context.motion.fast,
            curve: Curves.easeOut,
            width: expand ? double.infinity : null,
            constraints: BoxConstraints(
              minWidth: minWidth ?? 0,
              minHeight: height,
            ),
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            decoration: BoxDecoration(
              color: secondary
                  ? fluxerCssColorMix(
                      fill,
                      context.colors.textPrimary,
                      _secondaryMix(states),
                    )
                  : fluxerCssColorMix(online, _kBlack, _mix(states)),
              borderRadius: BorderRadius.circular(radius),
              border: _border(online, states),
            ),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyMedium.copyWith(
                  color: _textColor(context),
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  height: lineHeight / fontSize,
                ),
              ),
            ),
          );
          if (!ariaDisabled || _disabled) {
            return box;
          }
          return MouseRegion(cursor: SystemMouseCursors.basic, child: box);
        },
      ),
    );
    final String? message = tooltip;
    if (message == null || message.isEmpty) {
      return button;
    }
    return FluxerTooltip(
      message: message,
      excludeFromSemantics: true,
      child: button,
    );
  }
}
