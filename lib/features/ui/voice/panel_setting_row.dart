import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoicePanelListIcon extends StatelessWidget {
  const VoicePanelListIcon({required this.icon, super.key});

  final PhosphorIconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Center(
        child: PhosphorIcon(icon, size: 20, color: context.colors.textPrimary),
      ),
    );
  }
}

class VoicePanelSettingSwitchRow extends StatelessWidget {
  const VoicePanelSettingSwitchRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
    this.description,
    super.key,
  });

  final PhosphorIconData icon;
  final String label;
  final String? description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final textStyles = context.textStyles;
    final colors = context.colors;
    return FluxerTappable(
      onTap: () => onChanged(!value),
      semanticLabel: description != null ? '$label. $description' : label,
      toggled: value,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool isPressed = states.contains(WidgetState.pressed);
        return AnimatedContainer(
          duration: context.motion.fast,
          curve: context.motion.curve,
          color: isPressed
              ? colors.backgroundModifierHover.withValues(alpha: 0.45)
              : Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: <Widget>[
              VoicePanelListIcon(icon: icon),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      label,
                      style: textStyles.username.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    if (description != null) ...<Widget>[
                      const SizedBox(height: 2),
                      Text(
                        description!,
                        style: textStyles.bodySmall.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: layout.s4),
              FluxerSwitchControl(value: value),
            ],
          ),
        );
      },
    );
  }
}

class VoicePanelSettingSliderRow extends StatelessWidget {
  const VoicePanelSettingSliderRow({
    required this.icon,
    required this.label,
    required this.slider,
    super.key,
  });

  final PhosphorIconData icon;
  final String label;
  final Widget slider;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: <Widget>[
          VoicePanelListIcon(icon: icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ExcludeSemantics(
                  child: Text(
                    label,
                    style: context.textStyles.username.copyWith(
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
                slider,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
