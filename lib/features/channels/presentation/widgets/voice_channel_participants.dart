import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/voice_participant_drag_item.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/sidebar_drag/sidebar_drag_scope.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/sidebar_drag/sidebar_draggable.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_participant_row/status_icons.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_participant_row/voice_participant_row.dart';
import 'package:fluxer_app/features/guilds/providers/permissions_provider.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/voice/domain/participant_menu_surface.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/participant_menu.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_target.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/constants.dart';

class VoiceChannelParticipantsList extends ConsumerWidget {
  const VoiceChannelParticipantsList({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  static const double _kInset = 8;
  static const double _kTopPad = 2;
  static const double _kBottomPad = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String key = voiceChannelParticipantsFamilyKey(guildId, channelId);
    final List<VoiceSidebarParticipant> list = ref.watch(
      voiceChannelSidebarParticipantsProvider(key),
    );
    if (list.isEmpty) {
      return const SizedBox.shrink();
    }
    final bool desktop = usesDesktopPointerUi(context);
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: _kInset,
        end: desktop ? _kInset : 0,
        top: _kTopPad,
        bottom: _kBottomPad,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (int i = 0; i < list.length; i++) ...<Widget>[
            if (i > 0) const SizedBox(height: 1),
            _VoiceChannelParticipantTile(
              guildId: guildId,
              channelId: channelId,
              participant: list[i],
            ),
          ],
        ],
      ),
    );
  }
}

class _VoiceChannelParticipantTile extends ConsumerWidget {
  const _VoiceChannelParticipantTile({
    required this.guildId,
    required this.channelId,
    required this.participant,
  });

  static const double _kDragSourceOpacity = 0.5;
  static const double _kFeedbackOpacity = 0.8;
  static const double _kFeedbackMaxWidth = 220;
  static const Offset _kFeedbackOffset = Offset(-12, -16);

  final String guildId;
  final String channelId;
  final VoiceSidebarParticipant participant;

  Widget _buildDragFeedback(BuildContext context) {
    final VoiceSidebarParticipant p = participant;
    return Transform.translate(
      offset: _kFeedbackOffset,
      child: Opacity(
        opacity: _kFeedbackOpacity,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _kFeedbackMaxWidth),
          child: Material(
            color: context.colors.surfaceInteractiveHoverBg,
            borderRadius: context.layout.radiusMd,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  FluxerAvatar.user(
                    userId: p.userId,
                    imageUrl: p.avatarUrl,
                    fallbackText: p.displayName,
                    size: 24,
                    showStatus: false,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      p.displayName,
                      style: context.textStyles.channelName.copyWith(
                        color: context.colors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 20 / 14,
                      ),
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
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

  Future<void> _showParticipantMenu(
    BuildContext context,
    WidgetRef ref,
    Offset position,
  ) {
    final VoiceSidebarParticipant p = participant;
    return showVoiceParticipantMenu(
      context,
      ref,
      target: VoiceParticipantMenuTarget(
        participant: VoiceChannelParticipantData(
          userId: p.userId,
          voice: p.primaryVoice,
        ),
        tileId: voiceParticipantTileId(
          voice: p.primaryVoice,
          userId: p.userId,
          source: VoiceParticipantTileSource.camera,
        ),
        guildId: guildId,
        channelId: channelId,
        tileSource: VoiceParticipantTileSource.camera,
        surface: VoiceParticipantMenuSurface.participantList,
      ),
      position: position,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final VoiceSidebarParticipant p = participant;
    final VoiceSidebarVoiceFlags flags = ref.watch(
      voiceSidebarVoiceFlagsProvider(
        voiceSidebarVoiceFlagsKey(
          guildId: guildId,
          channelId: channelId,
          userId: p.userId,
        ),
      ),
    );
    final bool showMic = flags.guildMute || flags.selfMute;
    final bool showDeaf = flags.guildDeaf || flags.selfDeaf;
    final bool hasPriority = ref.watch(
      speaksWithPriorityProvider(p.primaryVoice.connectionId),
    );
    final bool hasIcons =
        hasPriority ||
        flags.selfVideo ||
        showMic ||
        showDeaf ||
        flags.selfStream;
    final bool desktop = usesDesktopPointerUi(context);
    final String accountUserId = watchAccountUserId(ref);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Widget row = VoiceParticipantRow(
      guildId: guildId,
      channelId: channelId,
      participant: p,
      isCurrentUser: p.userId == accountUserId,
      isStreaming: flags.selfStream,
      onMenu: (Offset position) => _showParticipantMenu(context, ref, position),
      statusSemanticWords: <String>[
        if (hasPriority) l10n.voiceSpeakingWithPriority,
        if (flags.selfVideo) l10n.navA11yCameraOn,
        if (flags.guildMute)
          l10n.voiceParticipantTooltipCommunityMuted
        else if (flags.selfMute)
          l10n.voiceParticipantTooltipMuted,
        if (flags.guildDeaf)
          l10n.voiceParticipantTooltipCommunityDeafened
        else if (flags.selfDeaf)
          l10n.voiceParticipantTooltipDeafened,
        if (flags.selfStream) l10n.userProfileVoiceStreaming,
      ],
      trailing: hasIcons
          ? VoiceParticipantStatusIcons(
              selfVideo: flags.selfVideo,
              showMic: showMic,
              micDanger: flags.guildMute,
              showDeaf: showDeaf,
              deafDanger: flags.guildDeaf,
              selfStream: flags.selfStream,
              hasPriority: hasPriority,
              desktop: desktop,
            )
          : null,
    );
    if (!desktop) {
      return row;
    }
    final bool canMoveMembers = hasPermission(
      ref.watch(
        guildPermissionsProvider(
          accountUserId,
        ).select((Map<String, int> permissions) => permissions[guildId] ?? 0),
      ),
      PermissionBits.moveMembers,
    );
    final Object? activeDrag = SidebarDragScope.activeItemOf(context);
    final bool isDragSource =
        activeDrag is VoiceParticipantDragItem &&
        activeDrag.userId == p.userId &&
        activeDrag.channelId == channelId;
    return SidebarDraggable<VoiceParticipantDragItem>(
      data: VoiceParticipantDragItem(
        userId: p.userId,
        guildId: guildId,
        channelId: channelId,
      ),
      enabled: canMoveMembers,
      feedback: _buildDragFeedback(context),
      child: Opacity(
        opacity: isDragSource ? _kDragSourceOpacity : 1,
        child: row,
      ),
    );
  }
}
