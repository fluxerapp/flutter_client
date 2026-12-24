import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_joining.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/waiting.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/prejoin/preview_tiles.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/providers/active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStagePrejoin extends ConsumerStatefulWidget {
  const VoiceStagePrejoin({
    required this.guildId,
    required this.channel,
    required this.mobile,
    super.key,
  });

  final String guildId;
  final Channel channel;
  final bool mobile;

  static const double _kBoxWidth = 440;
  static const double _kBoxHeight = 288;
  static const double _kMobileBoxHeight = 320;
  static const double _kBoxCenter = 0.45;
  static const double _kHeadingSize = 28;
  static const double _kMobileHeadingSize = 22;
  static const double _kSummarySize = 14;
  static const double _kJoinHeight = 40;
  static const double _kJoinMinWidth = 128;
  static const double _kJoinFontSize = 15;

  @override
  ConsumerState<VoiceStagePrejoin> createState() => _VoiceStagePrejoinState();
}

class _VoiceStagePrejoinState extends ConsumerState<VoiceStagePrejoin>
    with VoiceChannelJoining {
  @override
  Widget build(BuildContext context) {
    final String guildId = widget.guildId;
    final Channel channel = widget.channel;
    final bool mobile = widget.mobile;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool hidesStage = ref.watch(stageHidesStageProvider(channel.id));
    final StageInstance? instance = hidesStage
        ? null
        : ref.watch(stageInstanceProvider(channel.id));
    ref.listen<StageInstance?>(stageInstanceProvider(channel.id), (
      StageInstance? previous,
      StageInstance? next,
    ) {
      if ((previous == null) == (next == null)) {
        return;
      }
      final String topic = next?.topic.trim() ?? '';
      announceForScreenReader(
        context,
        next == null
            ? l10n.stageEnded
            : topic.isEmpty
            ? l10n.stageA11yNowLive
            : l10n.stageA11yLive(topic),
      );
    });
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(channel.id),
    );
    final bool eligible =
        ref.watch(voiceJoinEligibilityProvider(channel.id)).value?.canJoin ??
        true;
    final bool connecting = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isConnecting && s.channelId == channel.id,
      ),
    );
    final bool submitting = connecting || isJoining(channel.id);
    final bool locked = !eligible || !permissions.canConnect;
    final VoidCallback? join = locked || submitting
        ? null
        : () => unawaited(
            joinChannel(
              guildId: guildId,
              channelId: channel.id,
              channel: channel,
            ),
          );
    if (instance == null) {
      return VoiceStageWaiting(
        guildId: guildId,
        channel: channel,
        prejoin: (
          onJoin: () => unawaited(
            joinChannel(
              guildId: guildId,
              channelId: channel.id,
              channel: channel,
            ),
          ),
          locked: locked,
          submitting: submitting,
        ),
      );
    }
    final List<StageSpeaker> speakers = ref.watch(
      stageSpeakersProvider(guildId, channel.id),
    );
    final Set<String> speaking = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) => s.speakingKeys,
      ),
    );
    final double headingSize = mobile
        ? VoiceStagePrejoin._kMobileHeadingSize
        : VoiceStagePrejoin._kHeadingSize;
    final List<Widget> content = <Widget>[
      VoiceStagePreviewTiles(
        channel: channel,
        speakers: speakers,
        speaking: speaking,
        mobile: mobile,
      ),
      SizedBox(height: context.layout.s6),
      Semantics(
        header: true,
        label: l10n.stageA11yLiveStageHeading(channel.name),
        excludeSemantics: true,
        child: Text(
          channel.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: context.textStyles.heading.copyWith(
            color: context.colors.textPrimary,
            fontSize: headingSize,
            fontWeight: FontWeight.w700,
            height: (mobile ? 28 : 36) / headingSize,
          ),
        ),
      ),
      SizedBox(height: context.layout.s2),
      Text(
        stagePrejoinSummary(l10n, <String>[
          for (final StageSpeaker s in speakers) s.displayName,
        ]),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: context.textStyles.bodyMedium.copyWith(
          color: context.colors.textSecondary,
          fontSize: VoiceStagePrejoin._kSummarySize,
          height: 18 / VoiceStagePrejoin._kSummarySize,
        ),
      ),
      SizedBox(height: context.layout.s6),
      Semantics(
        label: l10n.stageJoinChannelLabel(channel.name),
        button: true,
        enabled: join != null,
        onTap: join,
        excludeSemantics: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            VoiceStageLiveButton(
              label: l10n.stageJoin,
              onPressed: join,
              height: VoiceStagePrejoin._kJoinHeight,
              minWidth: VoiceStagePrejoin._kJoinMinWidth,
              horizontalPadding: context.layout.s6,
              radius: context.layout.radiusMd.topLeft.x,
              fontSize: VoiceStagePrejoin._kJoinFontSize,
            ),
          ],
        ),
      ),
    ];
    return ColoredBox(
      color: VoiceStageSurface.kCanvas,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double boxHeight = mobile
              ? VoiceStagePrejoin._kMobileBoxHeight
              : VoiceStagePrejoin._kBoxHeight;
          final double width = (constraints.maxWidth - context.layout.s8).clamp(
            0,
            VoiceStagePrejoin._kBoxWidth,
          );
          final double top = math.max(
            0,
            constraints.maxHeight * VoiceStagePrejoin._kBoxCenter -
                boxHeight / 2,
          );
          return Stack(
            children: <Widget>[
              Positioned(
                top: top,
                left: (constraints.maxWidth - width) / 2,
                width: width,
                bottom: 0,
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: boxHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: content,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
