import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar_stack.dart';
import 'package:fluxer_app/features/voice/domain/stage_guild_line.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class GuildNavbarTooltipStageLine extends StatelessWidget {
  const GuildNavbarTooltipStageLine({required this.line, super.key});

  final StageGuildLine line;

  static const double _kGap = 4;
  static const double _kRowGap = 6;
  static const double _kCountsGap = 8;
  static const double _kBlockPad = 2;
  static const double _kStageIconSize = 16;
  static const double _kTitleSize = 14;
  static const double _kMetaSize = 13;
  static const double _kLineHeight = 20;
  static const double _kAvatarSize = 16;
  static const double _kAvatarOutline = 2;
  static const int _kMaxAvatars = 3;
  static const double _kCountIconSize = 14;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<StageSpeaker> speakers = line.speakers;
    final int speakerCount = speakers.length;
    final int listenerCount = line.listenerCount;
    final Color muted = context.colors.textPrimaryMuted;
    final TextStyle metaStyle = context.textStyles.bodySmall.copyWith(
      color: muted,
      fontSize: _kMetaSize,
      fontWeight: FontWeight.w400,
      height: _kLineHeight / _kMetaSize,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    Widget count(IconData icon, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      spacing: _kGap,
      children: <Widget>[
        Icon(icon, size: _kCountIconSize, color: muted),
        Text(label, maxLines: 1, softWrap: false, style: metaStyle),
      ],
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: _kBlockPad),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: _kGap,
        children: <Widget>[
          Row(
            spacing: _kRowGap,
            children: <Widget>[
              ChannelIcon(
                type: ChannelType.guildStageVoice,
                size: _kStageIconSize,
                color: context.colors.statusOnline,
              ),
              Flexible(
                child: Text(
                  line.title,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: context.colors.textPrimary,
                    fontSize: _kTitleSize,
                    fontWeight: FontWeight.w600,
                    height: _kLineHeight / _kTitleSize,
                  ),
                ),
              ),
            ],
          ),
          if (speakerCount > 0)
            Row(
              spacing: _kRowGap,
              children: <Widget>[
                FluxerAvatarStack(
                  size: _kAvatarSize,
                  outlineWidth: _kAvatarOutline,
                  outlineColor: context.colors.backgroundPrimary,
                  avatars: <Widget>[
                    for (final StageSpeaker speaker in speakers.take(
                      _kMaxAvatars,
                    ))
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
                Flexible(
                  child: Text(
                    stageSpeakerNames(l10n, <String>[
                      for (final StageSpeaker s in speakers) s.displayName,
                    ]),
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: metaStyle,
                  ),
                ),
              ],
            ),
          if (speakerCount > 0 || listenerCount > 0)
            Row(
              spacing: _kCountsGap,
              children: <Widget>[
                if (speakerCount > 0)
                  count(
                    PhosphorIconsFill.microphone,
                    l10n.stageSpeakingCount(speakerCount),
                  ),
                if (listenerCount > 0)
                  count(
                    PhosphorIconsFill.headphones,
                    l10n.stageAudienceCount(listenerCount),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
