import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/option_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/prejoin/preview_tiles.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/prejoin/state_disc.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStagePrejoin extends ConsumerWidget {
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
  static const double _kStateTitleSize = 20;
  static const double _kStateLineSize = 14;
  static const double _kJoinHeight = 40;
  static const double _kJoinMinWidth = 128;
  static const double _kJoinPadding = 24;
  static const double _kJoinPairPadding = 16;
  static const double _kJoinRadius = 9999;
  static const double _kJoinFontSize = 15;

  Future<VoiceJoinResult> _join(BuildContext context, WidgetRef ref) =>
      joinVoiceChannelWithConfirmation(
        ref: ref,
        context: context,
        guildId: guildId,
        channelId: channel.id,
        channel: channel,
      );

  Future<void> _joinAsSpeaker(BuildContext context, WidgetRef ref) async {
    final StageCommands commands = StageCommands(ref);
    final VoiceJoinResult result = await _join(context, ref);
    if (result == VoiceJoinResult.succeeded) {
      await commands.speakOnStageOnceJoined(guildId, channel.id);
    }
  }

  Widget _liveButton(
    String label,
    VoidCallback? onPressed, {
    bool paired = false,
    bool secondary = false,
  }) => VoiceStageLiveButton(
    label: label,
    onPressed: onPressed,
    height: _kJoinHeight,
    minWidth: _kJoinMinWidth,
    horizontalPadding: paired ? _kJoinPairPadding : _kJoinPadding,
    radius: _kJoinRadius,
    fontSize: _kJoinFontSize,
    secondary: secondary,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageInstance? instance = ref.watch(
      stageInstanceProvider(channel.id),
    );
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
    final bool ended = ref.watch(stageHasEndedProvider(channel.id));
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(channel.id),
    );
    final bool eligible =
        ref.watch(voiceJoinEligibilityProvider(channel.id)).value?.canJoin ??
        true;
    final bool submitting = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isConnecting && s.channelId == channel.id,
      ),
    );
    final bool canJoin = eligible && permissions.canConnect && !submitting;
    final List<StageSpeaker> speakers = ref.watch(
      stageSpeakersProvider(guildId, channel.id),
    );
    final Set<String> speaking = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) => s.speakingKeys,
      ),
    );
    final VoidCallback? join = canJoin
        ? () => unawaited(_join(context, ref))
        : null;
    final String stateKey = instance != null
        ? 'live'
        : '${permissions.canModerate ? 'moderator' : 'listener'}-'
              '${ended ? 'ended' : 'idle'}';
    final Widget joinButton = _liveButton(l10n.stageJoin, join);
    final TextStyle stateTitleStyle = context.textStyles.heading.copyWith(
      color: context.colors.textPrimary,
      fontSize: _kStateTitleSize,
      fontWeight: FontWeight.w600,
      height: 26 / _kStateTitleSize,
    );
    final List<Widget> content;
    if (instance != null) {
      final double headingSize = mobile ? _kMobileHeadingSize : _kHeadingSize;
      content = <Widget>[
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
        AnimatedSwitcher(
          duration: context.motion.normal,
          child: Text(
            stagePrejoinSummary(l10n, <String>[
              for (final StageSpeaker s in speakers) s.displayName,
            ]),
            key: ValueKey<int>(speakers.length),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium.copyWith(
              color: context.colors.textSecondary,
              fontSize: _kSummarySize,
              height: 18 / _kSummarySize,
            ),
          ),
        ),
        SizedBox(height: context.layout.s6),
        if (permissions.canManageSpeakers)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: context.layout.s2,
            children: <Widget>[
              Flexible(
                child: _liveButton(
                  l10n.stageJoinAsSpeaker,
                  canJoin
                      ? () => unawaited(_joinAsSpeaker(context, ref))
                      : null,
                  paired: true,
                ),
              ),
              Flexible(
                child: _liveButton(
                  l10n.stageJoinAsAudience,
                  join,
                  paired: true,
                  secondary: true,
                ),
              ),
            ],
          )
        else
          joinButton,
      ];
    } else if (permissions.canModerate) {
      content = <Widget>[
        VoiceStageStateDisc(channel: channel),
        SizedBox(height: context.layout.s4),
        Text(
          ended ? l10n.stageEnded : l10n.stageNotStarted,
          textAlign: TextAlign.center,
          style: stateTitleStyle,
        ),
        SizedBox(height: context.layout.s6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.layout.s2,
          children: <Widget>[
            VoiceStageOptionRow(
              icon: PhosphorIconsFill.broadcast,
              title: l10n.stageStart,
              description: l10n.stageStartDescription,
              primary: true,
              onPressed: canJoin
                  ? () => unawaited(() async {
                      final VoiceJoinResult result = await _join(context, ref);
                      if (result == VoiceJoinResult.succeeded &&
                          context.mounted) {
                        await showVoiceStageTopic(
                          context,
                          ref,
                          channel: channel,
                          mode: StageTopicMode.start,
                        );
                      }
                    }())
                  : null,
            ),
            VoiceStageOptionRow(
              icon: PhosphorIconsFill.microphone,
              title: l10n.stageJoinWithoutStarting,
              description: l10n.stageJoinWithoutStartingDescription,
              onPressed: join,
            ),
          ],
        ),
      ];
    } else {
      content = <Widget>[
        VoiceStageStateDisc(channel: channel),
        SizedBox(height: context.layout.s4),
        Text(
          ended ? l10n.stageEnded : l10n.stageNotStarted,
          textAlign: TextAlign.center,
          style: stateTitleStyle,
        ),
        if (!ended) ...<Widget>[
          SizedBox(height: context.layout.s2),
          Text(
            l10n.stageJoinAndWait,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium.copyWith(
              color: context.colors.textTertiary,
              fontSize: _kStateLineSize,
              height: 18 / _kStateLineSize,
            ),
          ),
          SizedBox(height: context.layout.s6),
          joinButton,
        ],
      ];
    }
    return ColoredBox(
      color: context.colors.backgroundPrimary,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double boxHeight = mobile ? _kMobileBoxHeight : _kBoxHeight;
          final double width = (constraints.maxWidth - context.layout.s8).clamp(
            0,
            _kBoxWidth,
          );
          final double top = math.max(
            0,
            constraints.maxHeight * _kBoxCenter - boxHeight / 2,
          );
          return Stack(
            children: <Widget>[
              Positioned(
                top: top,
                left: (constraints.maxWidth - width) / 2,
                width: width,
                bottom: 0,
                child: AnimatedSwitcher(
                  duration: context.motion.normal,
                  child: SingleChildScrollView(
                    key: ValueKey<String>(stateKey),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: boxHeight),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: content,
                      ),
                    ),
                  ),
                ),
              ),
              PositionedDirectional(
                start: context.layout.s4,
                bottom: context.layout.s4,
                child: VoiceStageInviteButton(channel: channel),
              ),
            ],
          );
        },
      ),
    );
  }
}
