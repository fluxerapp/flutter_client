import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/sidebar/speaker_slot.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageLiveSpeakersLine extends StatelessWidget {
  const VoiceStageLiveSpeakersLine({required this.speakers, super.key});

  final List<StageSpeaker> speakers;

  static const double _kHeight = 20;
  static const double _kFontSize = 13;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kHeight),
      child: Row(
        spacing: context.layout.s1_5,
        children: <Widget>[
          VoiceStageSpeakerSlot(
            speakers: speakers,
            iconColor: context.colors.textTertiary,
          ),
          Expanded(
            child: Text(
              stageSpeakerLine(FluxerLocalizations.of(context), <String>[
                for (final StageSpeaker s in speakers) s.displayName,
              ]),
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
                fontSize: _kFontSize,
                fontWeight: FontWeight.w400,
                height: _kHeight / _kFontSize,
                fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
