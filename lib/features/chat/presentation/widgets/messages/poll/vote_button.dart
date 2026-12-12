import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PollVoteButton extends StatelessWidget {
  const PollVoteButton({required this.onPressed, super.key});

  static const double _kDesktopHeight = 34;
  static const double _kMinWidth = 56;
  static const Duration _kDuration = Duration(milliseconds: 120);

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final String label = FluxerLocalizations.of(context).pollVote;
    final VoidCallback? onPressed = this.onPressed;
    if (onPressed == null) {
      return Semantics(
        container: true,
        button: true,
        enabled: false,
        label: label,
        excludeSemantics: true,
        child: _buildSurface(context, label, const <WidgetState>{
          WidgetState.disabled,
        }),
      );
    }
    return FluxerTappable(
      onTap: onPressed,
      semanticLabel: label,
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusLg,
      focusRingOutset: 2,
      builder: (BuildContext context, Set<WidgetState> states) =>
          _buildSurface(context, label, states),
    );
  }

  Widget _buildSurface(
    BuildContext context,
    String label,
    Set<WidgetState> states,
  ) {
    final PollColors colors = PollColors.of(context);
    final bool desktop = usesDesktopPointerUi(context);
    final bool disabled = states.contains(WidgetState.disabled);
    final Color text = context.colors.textPrimary;
    final Color fill = disabled
        ? colors.row
        : states.contains(WidgetState.pressed)
        ? fluxerCssColorMix(colors.mark, text, 0.82)
        : states.contains(WidgetState.hovered)
        ? fluxerCssColorMix(colors.mark, text, 0.9)
        : colors.mark;
    return AnimatedContainer(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : _kDuration,
      curve: Curves.ease,
      constraints: BoxConstraints(
        minWidth: _kMinWidth,
        minHeight: desktop ? _kDesktopHeight : FluxerButtonSize.small.height,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: desktop ? 11 : FluxerButtonSize.small.padding,
      ),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: context.layout.radiusLg,
      ),
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.categoryName.copyWith(
            color: disabled ? colors.meta : colors.onMark,
            fontSize: desktop ? 13 : FluxerButtonSize.small.fontSize,
            fontWeight: FontWeight.w600,
            height: desktop ? 18 / 13 : 1.4,
          ),
        ),
      ),
    );
  }
}
