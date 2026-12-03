import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageLiveSpeakersLine extends StatelessWidget {
  const VoiceStageLiveSpeakersLine({required this.speakers, super.key});

  final List<StageSpeaker> speakers;

  static const int _kLimit = 3;
  static const double _kAvatarSize = 20;
  static const double _kOverlap = -4;
  static const double _kRing = 2;
  static const double _kFontSize = 13;

  @override
  Widget build(BuildContext context) {
    final List<StageSpeaker> shown = speakers.take(_kLimit).toList();
    return Row(
      spacing: context.layout.s1_5,
      children: <Widget>[
        if (shown.isNotEmpty)
          Padding(
            padding: EdgeInsetsDirectional.only(start: context.layout.s1),
            child: FluxerAvatarStack(
              size: _kAvatarSize,
              overlap: _kOverlap,
              outlineWidth: _kRing,
              outlineColor: context.colors.backgroundSecondary,
              avatars: <Widget>[
                for (final StageSpeaker speaker in shown)
                  FluxerAvatar.user(
                    userId: speaker.userId,
                    imageUrl: speaker.avatarUrl,
                    fallbackText: speaker.displayName,
                    avatarColor: speaker.avatarColor,
                    size: _kAvatarSize,
                    showStatus: false,
                  ),
              ],
            ),
          ),
        Expanded(
          child: Text(
            stageLiveCardSpeakerLine(FluxerLocalizations.of(context), <String>[
              for (final StageSpeaker s in speakers) s.displayName,
            ]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textSecondary,
              fontSize: _kFontSize,
              height: 20 / _kFontSize,
            ),
          ),
        ),
      ],
    );
  }
}
