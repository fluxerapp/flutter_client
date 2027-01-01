import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/empty_mark.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/speaker_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/speakers_grid.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetSpeakersCard extends StatelessWidget {
  const VoiceJoinSheetSpeakersCard({
    required this.speakers,
    required this.onSeeAll,
    super.key,
  });

  final List<StageSpeaker> speakers;
  final VoidCallback onSeeAll;

  static const int _kMaxRows = 3;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerMenuGroup(
      children: <Widget>[
        if (speakers.isEmpty)
          VoiceJoinSheetRow(
            leading: const VoiceJoinSheetEmptyMark(),
            title: l10n.stageNobodyOnStageLine,
          )
        else if (speakers.length <= _kMaxRows)
          for (final StageSpeaker speaker in speakers)
            VoiceJoinSheetSpeakerRow(
              key: ValueKey<String>(speaker.userId),
              speaker: speaker,
              idleStatus: l10n.stageSpeakersHeading,
            )
        else
          VoiceJoinSheetSpeakersGrid(speakers: speakers, onSeeAll: onSeeAll),
      ],
    );
  }
}
