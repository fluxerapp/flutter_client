import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PollAddAnswerButton extends StatelessWidget {
  const PollAddAnswerButton({required this.onPressed, super.key});

  static const double _kTouchHeight = 48;
  static const double _kIconSlot = 46;
  static const double _kLabelGap = 5;
  static const double _kIconSize = 20;

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final String label = FluxerLocalizations.of(context).pollCreateAddAnswer;
    if (usesDesktopPointerUi(context)) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: FluxerButton.secondary(
          icon: PhosphorIconsBold.plus,
          label: label,
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: onPressed,
        ),
      );
    }
    final BorderRadius radius = context.layout.radiusLg;
    return FluxerTappable(
      onTap: onPressed,
      semanticLabel: label,
      excludeChildSemantics: true,
      focusRingRadius: radius,
      builder: (BuildContext context, Set<WidgetState> states) => Container(
        constraints: const BoxConstraints(minHeight: _kTouchHeight),
        decoration: BoxDecoration(
          color:
              states.contains(WidgetState.pressed) ||
                  states.contains(WidgetState.hovered)
              ? context.colors.backgroundModifierHover
              : null,
          borderRadius: radius,
          border: Border.all(color: context.colors.backgroundModifierAccent),
        ),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: _kIconSlot,
              child: PhosphorIcon(
                PhosphorIconsBold.plus,
                size: _kIconSize,
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(width: _kLabelGap),
            Expanded(
              child: Text(
                label,
                style: context.textStyles.bodyMedium.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
