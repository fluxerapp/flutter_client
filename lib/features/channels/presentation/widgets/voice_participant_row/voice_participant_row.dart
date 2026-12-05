import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_participant_row/speaking_avatar.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_participant_row/stream_hover_card.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/list/fluxer_selectable_row.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/watch_participant_stream.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class VoiceParticipantRow extends ConsumerStatefulWidget {
  const VoiceParticipantRow({
    required this.guildId,
    required this.channelId,
    required this.participant,
    required this.isCurrentUser,
    required this.isStreaming,
    required this.trailing,
    required this.onMenu,
    this.statusSemanticWords = const <String>[],
    super.key,
  });

  final String guildId;
  final String channelId;
  final VoiceSidebarParticipant participant;
  final bool isCurrentUser;
  final bool isStreaming;
  final Widget? trailing;
  final Future<void> Function(Offset position) onMenu;
  final List<String> statusSemanticWords;

  @override
  ConsumerState<VoiceParticipantRow> createState() =>
      _VoiceParticipantRowState();
}

class _VoiceParticipantRowState extends ConsumerState<VoiceParticipantRow> {
  bool _profileOpen = false;

  Future<void> _openProfile() async {
    setState(() => _profileOpen = true);
    try {
      await FluxerUserProfileSheet.show(
        context,
        userId: widget.participant.userId,
        guildId: widget.guildId,
      );
    } finally {
      if (mounted) {
        setState(() => _profileOpen = false);
      }
    }
  }

  Future<void> _watch() => watchParticipantStream(
    context,
    ref,
    voice: widget.participant.primaryVoice,
    guildId: widget.guildId,
    channelId: widget.channelId,
  );

  @override
  Widget build(BuildContext context) {
    final VoiceSidebarParticipant p = widget.participant;
    final bool speaking = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) =>
            voiceStateIsSpeaking(s.speakingKeys, p.primaryVoice),
      ),
    );
    final bool highlighted = _profileOpen;
    final bool connectedHere = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) =>
            s.isInCall(channelId: widget.channelId, guildId: widget.guildId),
      ),
    );
    final bool canWatch =
        widget.isStreaming && !(widget.isCurrentUser && connectedHere);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String semanticLabel = <String>[
      p.displayName,
      ...widget.statusSemanticWords,
    ].join(', ');
    final Map<CustomSemanticsAction, VoidCallback> semanticsActions =
        <CustomSemanticsAction, VoidCallback>{
          if (canWatch)
            CustomSemanticsAction(label: l10n.voiceWatchStream): () =>
                unawaited(_watch()),
        };
    if (!usesDesktopPointerUi(context)) {
      return _buildTouch(
        context,
        speaking: speaking,
        highlighted: highlighted,
        semanticLabel: semanticLabel,
        semanticsActions: semanticsActions,
      );
    }
    return _buildPointer(
      context,
      speaking: speaking,
      highlighted: highlighted,
      connectedHere: connectedHere,
      canWatch: canWatch,
      semanticLabel: semanticLabel,
      semanticsActions: semanticsActions,
    );
  }

  Widget _avatar({required bool speaking, required double size}) {
    final VoiceSidebarParticipant p = widget.participant;
    return VoiceParticipantSpeakingAvatar(
      userId: p.userId,
      avatarUrl: p.avatarUrl,
      displayName: p.displayName,
      speaking: speaking,
      size: size,
    );
  }

  Widget _name(BuildContext context, {required Color color}) {
    return Text(
      widget.participant.displayName,
      style: context.textStyles.channelName.copyWith(
        color: color,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 20 / 13,
      ),
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildTouch(
    BuildContext context, {
    required bool speaking,
    required bool highlighted,
    required String semanticLabel,
    required Map<CustomSemanticsAction, VoidCallback> semanticsActions,
  }) {
    final colors = context.colors;
    void openMenu() =>
        unawaited(widget.onMenu(contextMenuPositionAtCenter(context)));
    return Semantics(
      container: true,
      button: true,
      label: semanticLabel,
      onTap: () => unawaited(_openProfile()),
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        ...semanticsActions,
        CustomSemanticsAction(
          label: FluxerLocalizations.of(context).a11yMoreOptions,
        ): openMenu,
      },
      excludeSemantics: true,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: () => unawaited(_openProfile()),
        onSecondaryTapUp: (TapUpDetails details) =>
            unawaited(widget.onMenu(details.globalPosition)),
        onLongPress: () =>
            unawaited(widget.onMenu(contextMenuPositionAtCenter(context))),
        child: AnimatedContainer(
          duration: context.motion.fast,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: highlighted
                ? colors.backgroundModifierHover
                : Colors.transparent,
            borderRadius: context.layout.radiusMd,
          ),
          child: Row(
            children: <Widget>[
              _avatar(speaking: speaking, size: 20),
              const SizedBox(width: 6),
              Expanded(
                child: _name(
                  context,
                  color: speaking || widget.isCurrentUser
                      ? colors.textPrimary
                      : colors.textTertiary,
                ),
              ),
              if (widget.trailing != null) ...<Widget>[
                const SizedBox(width: 4),
                widget.trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPointer(
    BuildContext context, {
    required bool speaking,
    required bool highlighted,
    required bool connectedHere,
    required bool canWatch,
    required String semanticLabel,
    required Map<CustomSemanticsAction, VoidCallback> semanticsActions,
  }) {
    final VoiceSidebarParticipant p = widget.participant;
    final colors = context.colors;
    final String tileId = voiceParticipantTileId(
      voice: p.primaryVoice,
      userId: p.userId,
      source: VoiceParticipantTileSource.screenShare,
    );
    final bool watching =
        connectedHere &&
        ref.watch(
          voiceScreenShareWatchTileProvider.select(
            (Set<String> ids) => ids.contains(tileId),
          ),
        );
    final Widget row = FluxerSelectableRow(
      isSelected: false,
      isActive: highlighted,
      selectedColor: Colors.transparent,
      hoverColor: colors.backgroundModifierHover,
      pressedColor: colors.backgroundModifierHover,
      borderRadius: context.layout.radiusMd,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      semanticLabel: semanticLabel,
      customSemanticsActions: semanticsActions,
      onTap: () => unawaited(_openProfile()),
      onDoubleTap: canWatch ? () => unawaited(_watch()) : null,
      waitForDoubleTap: true,
      onContextMenuRequested: (TapUpDetails details) =>
          widget.onMenu(details.globalPosition),
      childBuilder: (BuildContext context, Set<WidgetState> states) {
        final bool emphasized =
            speaking ||
            widget.isCurrentUser ||
            states.contains(WidgetState.hovered);
        return Row(
          children: <Widget>[
            _avatar(speaking: speaking, size: 20),
            const SizedBox(width: 6),
            Expanded(
              child: _name(
                context,
                color: emphasized ? colors.textPrimary : colors.textTertiary,
              ),
            ),
            if (widget.trailing != null) ...<Widget>[
              const SizedBox(width: 6),
              widget.trailing!,
            ],
          ],
        );
      },
    );
    if (!widget.isStreaming) {
      return row;
    }
    return VoiceStreamHoverCardRegion(
      enabled: !_profileOpen,
      previewUrl: buildViewerStreamPreviewUrl(
        baseUrl: ref.watch(fluxerBaseUrlProvider),
        voice: p.primaryVoice,
        isScreenShareTile: true,
      ),
      isWatching: watching,
      onWatch: canWatch ? _watch : null,
      child: row,
    );
  }
}
