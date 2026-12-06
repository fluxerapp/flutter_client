import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/domain/hud_tone.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_pressable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef _ToneColors = ({Color background, Color hover, Color foreground});

class VoiceHudControlButton extends StatelessWidget {
  static const _ToneColors _kNeutralTone = (
    background: Color(0x0DFFFFFF),
    hover: Color(0x1FFFFFFF),
    foreground: Color(0xE6FFFFFF),
  );
  static const _ToneColors _kDangerTone = (
    background: Color(0x29FF453A),
    hover: Color(0x3DFF453A),
    foreground: Color(0xFFFF453A),
  );
  static const _ToneColors _kSuccessTone = (
    background: Color(0x2930D158),
    hover: Color(0x3D30D158),
    foreground: Color(0xFF30D158),
  );
  static const _ToneColors _kDisconnectTone = (
    background: Color(0xFFFF3B30),
    hover: Color(0xFFFF453A),
    foreground: Color(0xFFFFFFFF),
  );
  static const double kSize = 44;
  static const double kRadius = 16;
  static const double kIconSize = 22;
  static const Color kFocusBorder = Color(0xFFFFFFFF);
  static const double kFocusBorderWidth = 2;
  static const double _kDisabledOpacity = 0.45;
  static const double _kCaretInset = -2;

  const VoiceHudControlButton({
    required this.tone,
    required this.tooltip,
    required this.onPressed,
    this.icon,
    this.glyph,
    this.semanticLabel,
    this.semanticHint,
    this.semanticEnabled,
    this.toggled,
    this.onSecondaryPressed,
    this.settingsTooltip,
    this.onSettingsPressed,
    super.key,
  }) : assert(icon != null || glyph != null, 'needs an icon or a glyph');

  final PhosphorIconData? icon;
  final Widget? glyph;
  final VoiceHudTone tone;
  final String tooltip;
  final ValueChanged<BuildContext>? onPressed;
  final String? semanticLabel;
  final String? semanticHint;
  final bool? semanticEnabled;
  final bool? toggled;
  final ValueChanged<BuildContext>? onSecondaryPressed;
  final String? settingsTooltip;
  final ValueChanged<BuildContext>? onSettingsPressed;

  @override
  Widget build(BuildContext context) {
    final _ToneColors colors = switch (tone) {
      VoiceHudTone.neutral => _kNeutralTone,
      VoiceHudTone.danger => _kDangerTone,
      VoiceHudTone.success => _kSuccessTone,
      VoiceHudTone.disconnect => _kDisconnectTone,
    };
    final Widget button = VoiceHudPressable(
      tooltip: tooltip,
      semanticLabel: semanticLabel,
      semanticHint: semanticHint,
      semanticEnabled: semanticEnabled,
      toggled: toggled,
      onPressed: onPressed,
      onSecondaryPressed: onSecondaryPressed,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool disabled = states.contains(WidgetState.disabled);
        return AnimatedContainer(
          duration: context.motion.normal,
          curve: context.motion.curve,
          width: kSize,
          height: kSize,
          transform: Matrix4.translationValues(
            0,
            states.contains(WidgetState.pressed) ? 1 : 0,
            0,
          ),
          decoration: BoxDecoration(
            color: states.contains(WidgetState.hovered)
                ? colors.hover
                : colors.background,
            borderRadius: BorderRadius.circular(kRadius),
            border: states.contains(WidgetState.focused)
                ? Border.all(color: kFocusBorder, width: kFocusBorderWidth)
                : null,
          ),
          child: Center(
            child: Opacity(
              opacity: disabled ? _kDisabledOpacity : 1,
              child: IconTheme.merge(
                data: IconThemeData(size: kIconSize, color: colors.foreground),
                child:
                    glyph ??
                    PhosphorIcon(
                      icon!,
                      size: kIconSize,
                      color: colors.foreground,
                    ),
              ),
            ),
          ),
        );
      },
    );
    if (!usesDesktopPointerUi(context)) {
      final ValueChanged<BuildContext>? secondary =
          onSecondaryPressed ?? onSettingsPressed;
      if (secondary == null) {
        return button;
      }
      return FluxerGestureDetector(
        excludeFromSemantics: true,
        onLongPress: () => secondary(context),
        child: button,
      );
    }
    if (settingsTooltip == null) {
      return button;
    }
    return SizedBox.square(
      dimension: kSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          button,
          PositionedDirectional(
            top: _kCaretInset,
            end: _kCaretInset,
            child: _VoiceHudSettingsCaret(
              tooltip: settingsTooltip!,
              onPressed: onSettingsPressed,
            ),
          ),
        ],
      ),
    );
  }
}

class _VoiceHudSettingsCaret extends StatelessWidget {
  static const double _kSize = 17;
  static const double _kRadius = 7;
  static const double _kIconSize = 10;
  static const Color _kBorder = Color(0x24FFFFFF);
  static const Color _kIcon = Color(0xE0FFFFFF);
  static const List<BoxShadow> _kShadow = <BoxShadow>[
    BoxShadow(color: Color(0x80000000), blurRadius: 16, offset: Offset(0, 6)),
  ];

  const _VoiceHudSettingsCaret({
    required this.tooltip,
    required this.onPressed,
  });

  final String tooltip;
  final ValueChanged<BuildContext>? onPressed;

  @override
  Widget build(BuildContext context) {
    return VoiceHudPressable(
      tooltip: tooltip,
      onPressed: onPressed,
      builder: (BuildContext context, Set<WidgetState> states) {
        return Opacity(
          opacity: states.contains(WidgetState.disabled)
              ? VoiceHudControlButton._kDisabledOpacity
              : 1,
          child: Container(
            width: _kSize,
            height: _kSize,
            decoration: BoxDecoration(
              color: VoiceDesktopStage.kSurface,
              borderRadius: BorderRadius.circular(_kRadius),
              border: Border.all(
                color: states.contains(WidgetState.focused)
                    ? VoiceHudControlButton.kFocusBorder
                    : _kBorder,
              ),
              boxShadow: _kShadow,
            ),
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsBold.caretDown,
                size: _kIconSize,
                color: states.contains(WidgetState.hovered)
                    ? Colors.white
                    : _kIcon,
              ),
            ),
          ),
        );
      },
    );
  }
}

class VoiceHudSeparator extends StatelessWidget {
  static const double kWidth = 1;
  static const double _kHeight = 22;
  static const Color _kColor = Color(0x1FFFFFFF);

  const VoiceHudSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: kWidth,
      height: _kHeight,
      decoration: BoxDecoration(
        color: _kColor,
        borderRadius: BorderRadius.circular(kWidth),
      ),
    );
  }
}
