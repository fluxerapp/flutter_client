import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/speaker_backdrop.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/tile_disc.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStagePreviewTiles extends StatelessWidget {
  const VoiceStagePreviewTiles({
    required this.channel,
    required this.speakers,
    required this.speaking,
    required this.mobile,
    super.key,
  });

  final Channel channel;
  final List<StageSpeaker> speakers;
  final Set<String> speaking;
  final bool mobile;

  static const int _kLimit = 3;
  static const double _kTileWidth = 160;
  static const double _kMobileTileWidth = 112;
  static const double _kGap = 8;
  static const double _kAvatarSize = 48;
  static const double _kMobileAvatarSize = 40;
  static const double _kRingWidth = 2;
  static const double _kInset = 8;

  @override
  Widget build(BuildContext context) {
    final double width = mobile ? _kMobileTileWidth : _kTileWidth;
    final double height = width * 9 / 16;
    final List<StageSpeaker> shown = speakers.take(_kLimit).toList();
    if (shown.isEmpty) {
      return SizedBox(
        height: height,
        child: Center(child: _StageDisc(channel: channel)),
      );
    }
    final int count = shown.length;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          for (int index = 0; index < count; index++)
            Transform.translate(
              offset: Offset(
                (rtl ? -1 : 1) * (index - (count - 1) / 2) * (width + _kGap),
                0,
              ),
              child: _tile(context, shown[index], width: width, height: height),
            ),
        ],
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    StageSpeaker speaker, {
    required double width,
    required double height,
  }) {
    final bool isSpeaking = voiceStateIsSpeaking(speaking, speaker.voiceState);
    return VoiceStageSpeakerBackdrop(
      avatarColor: speaker.tileColor,
      width: width,
      height: height,
      borderRadius: context.layout.radiusLg,
      border: isSpeaking
          ? Border.all(color: context.colors.statusOnline, width: _kRingWidth)
          : null,
      child: Stack(
        children: <Widget>[
          Center(
            child: FluxerAvatar.user(
              userId: speaker.userId,
              imageUrl: speaker.avatarUrl,
              fallbackText: speaker.displayName,
              avatarColor: speaker.avatarColor,
              size: mobile ? _kMobileAvatarSize : _kAvatarSize,
              showStatus: false,
            ),
          ),
          if (speaker.muted)
            PositionedDirectional(
              bottom: _kInset,
              end: _kInset,
              child: VoiceStageTileDisc(
                icon: PhosphorIconsFill.microphoneSlash,
                danger: speaker.serverMuted,
              ),
            ),
        ],
      ),
    );
  }
}

class _StageDisc extends StatelessWidget {
  const _StageDisc({required this.channel});

  final Channel channel;

  static const double _kSize = 64;
  static const double _kIconSize = 32;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: _kSize,
        height: _kSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.colors.backgroundTertiary,
          shape: BoxShape.circle,
        ),
        child: ChannelIcon(
          type: channel.type,
          channel: channel,
          size: _kIconSize,
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}
