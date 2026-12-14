import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PollVoteMark extends StatelessWidget {
  const PollVoteMark({
    required this.checked,
    this.square = false,
    this.enabled = true,
    super.key,
  });

  static const double kSize = 18;
  static const double _kIconSize = 12;
  static const double _kRingWidth = 1.5;
  static const double _kUncheckedScale = 0.6;
  static const Duration _kDuration = Duration(milliseconds: 120);

  final bool checked;
  final bool square;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final PollColors colors = PollColors.of(context);
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _kDuration;
    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.ease,
        width: kSize,
        height: kSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: checked ? colors.mark : Colors.transparent,
          borderRadius: square
              ? context.layout.radiusSm
              : context.layout.radiusFull,
          border: checked
              ? null
              : Border.all(
                  color: enabled ? colors.ring : colors.ringDisabled,
                  width: _kRingWidth,
                ),
        ),
        child: AnimatedOpacity(
          opacity: checked ? 1 : 0,
          duration: duration,
          curve: Curves.ease,
          child: AnimatedScale(
            scale: checked ? 1 : _kUncheckedScale,
            duration: duration,
            curve: Curves.ease,
            child: PhosphorIcon(
              PhosphorIconsBold.check,
              size: _kIconSize,
              color: colors.onMark,
            ),
          ),
        ),
      ),
    );
  }
}
