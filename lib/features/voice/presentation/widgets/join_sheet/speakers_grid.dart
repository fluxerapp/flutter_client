import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/see_all_face.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/speaker_face.dart';
import 'package:fluxer_app/features/voice/utils/large_text_layout.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetSpeakersGrid extends StatelessWidget {
  const VoiceJoinSheetSpeakersGrid({
    required this.speakers,
    required this.onSeeAll,
    super.key,
  });

  final List<StageSpeaker> speakers;
  final VoidCallback onSeeAll;

  static const int _kRows = 2;
  static const int _kColumns = 4;
  static const int _kLargeTextColumns = 3;

  @override
  Widget build(BuildContext context) {
    final int columns = usesLargeTextLayout(context)
        ? _kLargeTextColumns
        : _kColumns;
    final int capacity = columns * _kRows;
    final bool overflows = speakers.length > capacity;
    final int shown = overflows ? capacity - 1 : speakers.length;
    final List<Widget> cells = <Widget>[
      for (final StageSpeaker speaker in speakers.take(shown))
        VoiceJoinSheetSpeakerFace(
          key: ValueKey<String>(speaker.userId),
          speaker: speaker,
        ),
      if (overflows)
        VoiceJoinSheetSeeAllFace(
          remaining: speakers.length - shown,
          total: speakers.length,
          onPressed: onSeeAll,
        ),
    ];
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.layout.s2,
        vertical: context.layout.s4,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: context.layout.s4,
        children: <Widget>[
          for (int start = 0; start < cells.length; start += columns)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (int index = start; index < start + columns; index++)
                  Expanded(
                    child: index < cells.length
                        ? cells[index]
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
