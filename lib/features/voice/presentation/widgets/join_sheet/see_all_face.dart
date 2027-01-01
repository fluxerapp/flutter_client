import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/face_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetSeeAllFace extends StatelessWidget {
  const VoiceJoinSheetSeeAllFace({
    required this.remaining,
    required this.total,
    required this.onPressed,
    super.key,
  });

  final int remaining;
  final int total;
  final VoidCallback onPressed;

  static const double _kFontSize = 16;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerTappable(
      onTap: onPressed,
      semanticLabel: l10n.stageJoinSheetSeeEveryone(total),
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusXl,
      builder: (BuildContext context, Set<WidgetState> states) =>
          VoiceJoinSheetFaceLabel(
            face: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.colors.buttonSecondaryFill,
              ),
              child: SizedBox.square(
                dimension: VoiceJoinSheetFaceLabel.kFaceSize,
                child: Center(
                  child: Text(
                    '+$remaining',
                    textScaler: kIconInitialsTextScaler,
                    style: context.textStyles.channelName.copyWith(
                      color: context.colors.buttonSecondaryText,
                      fontSize: _kFontSize,
                    ),
                  ),
                ),
              ),
            ),
            label: l10n.stageJoinSheetSeeAll,
          ),
    );
  }
}
