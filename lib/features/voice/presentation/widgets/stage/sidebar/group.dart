import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/guild_sidebar/line_reveal.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_activatable.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/domain/participant_menu_surface.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/participant_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/sidebar/speaker_slot.dart';
import 'package:fluxer_app/features/voice/providers/active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_target.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSidebarGroup extends ConsumerStatefulWidget {
  const VoiceStageSidebarGroup({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  static const double _kInset = 8;
  static const double _kTopPad = 2;
  static const double _kStackedTopPad = 1;
  static const double _kBottomPad = 3;
  static const double _kRowVertical = 3;
  static const double _kFontSize = 13;
  static const double _kLineHeight = 20;
  static const double _kIconSize = 16;
  static const double _kAudienceGap = 4;

  @override
  ConsumerState<VoiceStageSidebarGroup> createState() =>
      _VoiceStageSidebarGroupState();
}

class _VoiceStageSidebarGroupState
    extends ConsumerState<VoiceStageSidebarGroup> {
  bool _hovered = false;

  Future<void> _showSpeakerMenu(StageSpeaker speaker, Offset position) =>
      showVoiceParticipantMenu(
        context,
        ref,
        target: VoiceParticipantMenuTarget(
          participant: VoiceChannelParticipantData(
            userId: speaker.userId,
            voice: speaker.voiceState,
          ),
          tileId: voiceParticipantTileId(
            voice: speaker.voiceState,
            userId: speaker.userId,
            source: VoiceParticipantTileSource.camera,
          ),
          guildId: widget.guildId,
          channelId: widget.channelId,
          tileSource: VoiceParticipantTileSource.camera,
          surface: VoiceParticipantMenuSurface.participantList,
        ),
        position: position,
      );

  Future<void> _showSpeakers(Offset position, List<StageSpeaker> speakers) {
    if (speakers.length == 1) {
      return _showSpeakerMenu(speakers.single, position);
    }
    return FluxerActionMenu.show(
      context,
      position: position,
      sheetTitle: FluxerLocalizations.of(context).stageSpeakersHeading,
      builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
        for (final StageSpeaker speaker in speakers)
          FluxerMenuItem(
            label: speaker.displayName,
            icon: speaker.muted
                ? PhosphorIconsFill.microphoneSlash
                : PhosphorIconsFill.microphone,
            onPressed: () {
              close();
              unawaited(_showSpeakerMenu(speaker, position));
            },
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    final List<StageSpeaker> entries = ref.watch(
      stageSpeakersProvider(guildId, channelId),
    );
    final int listening = ref.watch(
      stageShownListenerCountProvider(guildId, channelId),
    );
    final String? hiddenConnection =
        ref.watch(stageHidesConnectionProvider(channelId))
        ? ref.watch(
            voiceSessionProvider.select(
              (VoiceSessionState s) => s.activeConnectionId,
            ),
          )
        : null;
    final bool occupied = ref
        .watch(stageStoredVoiceStatesProvider(guildId, channelId))
        .any((VoiceState state) => state.connectionId != hiddenConnection);
    final bool inThisStage = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) =>
            s.isInCall(channelId: channelId, guildId: guildId),
      ),
    );
    final bool live = ref.watch(stageLiveProvider(channelId));
    final bool hasEnded = ref.watch(stageHasEndedProvider(channelId));
    final bool ended = !inThisStage && !live && hasEnded;
    final List<StageSpeaker> speakers = ended
        ? const <StageSpeaker>[]
        : entries;
    final bool onCard =
        speakers.isEmpty && ref.watch(stageOnLiveCardProvider(channelId));
    final bool hasContent = !onCard || (listening > 0 && !ended);
    final bool visible = !ended && hasContent && (occupied || live || hasEnded);
    final bool stacked =
        ref.watch(stageInstanceProvider(channelId)) != null ||
        inThisStage ||
        hasEnded;
    final bool desktop = usesDesktopPointerUi(context);
    return GuildSidebarLineReveal(
      shown: visible,
      line: visible
          ? _buildRow(
              context,
              speakers: speakers,
              listening: listening,
              ended: ended,
              onCard: onCard,
            )
          : const SizedBox.shrink(),
      builder: (BuildContext context, Widget? line) => line == null
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                VoiceStageSidebarGroup._kInset,
                stacked
                    ? VoiceStageSidebarGroup._kStackedTopPad
                    : VoiceStageSidebarGroup._kTopPad,
                desktop ? VoiceStageSidebarGroup._kInset : 0,
                VoiceStageSidebarGroup._kBottomPad,
              ),
              child: line,
            ),
    );
  }

  Widget _buildRow(
    BuildContext context, {
    required List<StageSpeaker> speakers,
    required int listening,
    required bool ended,
    required bool onCard,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool selected = ref.watch(
      activeChannelIdProvider.select((String? id) => id == widget.channelId),
    );
    final Set<String> speakingUserIds = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) => <String>{
          for (final StageSpeaker speaker in speakers)
            if (voiceStateIsSpeaking(s.speakingKeys, speaker.voiceState))
              speaker.userId,
        },
      ),
    );
    final List<StageSpeaker> speakingFirst = <StageSpeaker>[
      for (final StageSpeaker s in speakers)
        if (speakingUserIds.contains(s.userId)) s,
      for (final StageSpeaker s in speakers)
        if (!speakingUserIds.contains(s.userId)) s,
    ];
    final Color color = _hovered
        ? context.colors.textSecondary
        : selected
        ? context.colors.textTertiary
        : context.colors.textTertiaryMuted;
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: color,
      fontSize: VoiceStageSidebarGroup._kFontSize,
      fontWeight: FontWeight.w400,
      height:
          VoiceStageSidebarGroup._kLineHeight /
          VoiceStageSidebarGroup._kFontSize,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    final String line = stageSpeakerLine(l10n, <String>[
      for (final StageSpeaker s in speakers) s.displayName,
    ]);
    final String audienceLabel = l10n.stageAudienceCount(listening);
    void open() => DrawerNavigationCoordinator.openImmersiveGuildVoiceCall(
      ProviderScope.containerOf(context),
      guildId: widget.guildId,
      channelId: widget.channelId,
    );
    final bool touch = !usesDesktopPointerUi(context);
    final List<StageSpeaker> menuSpeakers = onCard
        ? const <StageSpeaker>[]
        : speakingFirst;
    void showSpeakers() => unawaited(
      _showSpeakers(contextMenuPositionAtCenter(context), menuSpeakers),
    );
    return Semantics(
      button: true,
      label: <String>[
        if (!onCard && speakers.isEmpty)
          l10n.stageNobodyOnStageLine
        else if (!onCard) ...<String>[
          l10n.stageSpeakersHeading,
          for (final StageSpeaker s in speakers) s.displayName,
        ],
        if (listening > 0 && !ended) audienceLabel,
      ].join(', '),
      onTap: open,
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        if (menuSpeakers.isNotEmpty)
          CustomSemanticsAction(label: l10n.a11yMoreOptions): showSpeakers,
      },
      focusable: true,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: FluxerActivatable(
          onActivate: open,
          onContextMenu: menuSpeakers.isEmpty ? null : showSpeakers,
          focusRingRadius: context.layout.radiusMd,
          child: FluxerGestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTap: open,
            onLongPress: menuSpeakers.isEmpty ? null : showSpeakers,
            child: Container(
              constraints: touch
                  ? BoxConstraints(minHeight: context.layout.touchTargetMin)
                  : null,
              padding: EdgeInsets.symmetric(
                horizontal: context.layout.s2,
                vertical: VoiceStageSidebarGroup._kRowVertical,
              ),
              decoration: BoxDecoration(
                color: _hovered ? context.colors.backgroundModifierHover : null,
                borderRadius: context.layout.radiusMd,
              ),
              child: Row(
                spacing: context.layout.s1_5,
                children: <Widget>[
                  Visibility.maintain(
                    visible: !onCard,
                    child: VoiceStageSpeakerSlot(
                      speakers: speakingFirst,
                      iconColor: color,
                      speakingUserIds: speakingUserIds,
                      ringSpeaking: true,
                    ),
                  ),
                  Expanded(
                    child: Visibility.maintain(
                      visible: !onCard,
                      child: Text(
                        line,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                        style: style,
                      ),
                    ),
                  ),
                  if (listening > 0)
                    Visibility.maintain(
                      visible: !ended,
                      child: FluxerTooltip(
                        message: audienceLabel,
                        excludeFromSemantics: true,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: VoiceStageSidebarGroup._kAudienceGap,
                          children: <Widget>[
                            Icon(
                              PhosphorIconsFill.headphones,
                              size: VoiceStageSidebarGroup._kIconSize,
                              color: color,
                            ),
                            Text(
                              NumberFormat.decimalPattern(
                                l10n.localeName,
                              ).format(listening),
                              style: style,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
