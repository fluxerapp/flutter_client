import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/providers/active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStagePipCard extends ConsumerWidget {
  const VoiceStagePipCard({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  static const int _kMaxAvatars = 3;
  static const double _kOverlap = 0.3;
  static const double _kRingWidth = 2;
  static const double _kDotSize = 6;
  static const double _kTopicMinHeight = 80;
  static const double _kTopicSize = 11;
  static const double _kAvatarFraction = 0.38;
  static const double _kMinAvatar = 24;
  static const double _kMaxAvatar = 64;
  static const double _kIconFraction = 0.5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StageInstance? instance = ref.watch(stageInstanceProvider(channelId));
    final List<StageSpeaker> speakers = ref.watch(
      stageSpeakersProvider(guildId, channelId),
    );
    final Set<String> speakingKeys = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) => s.speakingKeys,
      ),
    );
    final List<StageSpeaker> shown = <StageSpeaker>[
      ...speakers.where(
        (StageSpeaker s) => voiceStateIsSpeaking(speakingKeys, s.voiceState),
      ),
      ...speakers.where(
        (StageSpeaker s) => !voiceStateIsSpeaking(speakingKeys, s.voiceState),
      ),
    ].take(_kMaxAvatars).toList();
    final String? topic = instance?.topic;
    return ColoredBox(
      color: Color.alphaBlend(
        context.colors.backgroundTertiary,
        context.colors.backgroundSecondary,
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double shortest = math.min(
            constraints.maxWidth,
            constraints.maxHeight,
          );
          final double avatar = (shortest * _kAvatarFraction).clamp(
            _kMinAvatar,
            _kMaxAvatar,
          );
          final bool showTopic =
              topic != null && constraints.maxHeight >= _kTopicMinHeight;
          final Widget visual = shown.isEmpty
              ? Container(
                  width: avatar,
                  height: avatar,
                  decoration: BoxDecoration(
                    color: context.colors.backgroundSecondary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: ChannelIcon(
                      type: ChannelType.guildStageVoice,
                      size: avatar * _kIconFraction,
                      color: instance != null
                          ? context.colors.statusOnline
                          : context.colors.textSecondary,
                    ),
                  ),
                )
              : SizedBox(
                  height: avatar + _kRingWidth * 2,
                  width:
                      avatar * (1 - _kOverlap) * (shown.length - 1) +
                      avatar +
                      _kRingWidth * 2,
                  child: Stack(
                    children: <Widget>[
                      for (int i = shown.length - 1; i >= 0; i--)
                        Positioned(
                          left: i * avatar * (1 - _kOverlap),
                          child: Container(
                            padding: const EdgeInsets.all(_kRingWidth),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  voiceStateIsSpeaking(
                                    speakingKeys,
                                    shown[i].voiceState,
                                  )
                                  ? context.colors.statusOnline
                                  : context.colors.backgroundTertiary,
                            ),
                            child: FluxerAvatar.user(
                              userId: shown[i].userId,
                              imageUrl: shown[i].avatarUrl,
                              fallbackText: shown[i].displayName,
                              avatarColor: shown[i].avatarColor,
                              size: avatar,
                              showStatus: false,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
          return Padding(
            padding: EdgeInsets.all(context.layout.s2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: context.layout.s1_5,
              children: <Widget>[
                Flexible(
                  child: FittedBox(fit: BoxFit.scaleDown, child: visual),
                ),
                if (showTopic)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: context.layout.s1,
                    children: <Widget>[
                      Container(
                        width: _kDotSize,
                        height: _kDotSize,
                        decoration: BoxDecoration(
                          color: context.colors.statusOnline,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          topic,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodySmall.copyWith(
                            color: context.colors.textPrimary,
                            fontSize: _kTopicSize,
                            fontWeight: FontWeight.w600,
                            height: 14 / _kTopicSize,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
