import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_pressable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceDesktopCornerButton extends StatelessWidget {
  static const double kSize = 42;
  static const double _kRadius = 14;
  static const double _kIconSize = 21;
  static const Color _kBorder = Color(0x1FFFFFFF);
  static const Color _kBorderHover = Color(0x33FFFFFF);
  static const List<BoxShadow> _kShadow = <BoxShadow>[
    BoxShadow(color: Color(0x42000000), blurRadius: 10, offset: Offset(0, 3)),
  ];

  const VoiceDesktopCornerButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.toggled = false,
    this.badge,
    this.semanticLabel,
    super.key,
  });

  final PhosphorIconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool toggled;
  final Widget? badge;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return VoiceHudPressable(
      tooltip: tooltip,
      semanticLabel: semanticLabel,
      toggled: toggled,
      onPressed: (_) => onPressed(),
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool focused = states.contains(WidgetState.focused);
        final bool highlighted =
            toggled || states.contains(WidgetState.hovered);
        return Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            AnimatedContainer(
              duration: context.motion.normal,
              curve: context.motion.curve,
              width: kSize,
              height: kSize,
              decoration: BoxDecoration(
                color: highlighted
                    ? VoiceDesktopStage.kSurfaceHover
                    : VoiceDesktopStage.kSurface,
                borderRadius: BorderRadius.circular(_kRadius),
                border: Border.all(
                  color: focused
                      ? VoiceHudControlButton.kFocusBorder
                      : highlighted
                      ? _kBorderHover
                      : _kBorder,
                  width: focused ? VoiceHudControlButton.kFocusBorderWidth : 1,
                ),
                boxShadow: _kShadow,
              ),
              child: Center(
                child: PhosphorIcon(
                  icon,
                  size: _kIconSize,
                  color: Colors.white,
                ),
              ),
            ),
            ?badge,
          ],
        );
      },
    );
  }
}
