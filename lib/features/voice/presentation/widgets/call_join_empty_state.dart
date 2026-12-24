import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_avatar.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/voice/channel_join_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_joining.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/e2ee_indicator.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_empty_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class VoiceCallJoinEmptyState extends ConsumerStatefulWidget {
  const VoiceCallJoinEmptyState({
    required this.channelId,
    required this.participantPreviewCount,
    super.key,
  });

  final String channelId;
  final int participantPreviewCount;

  @override
  ConsumerState<VoiceCallJoinEmptyState> createState() =>
      _VoiceCallJoinEmptyStateState();
}

class _VoiceCallJoinEmptyStateState
    extends ConsumerState<VoiceCallJoinEmptyState>
    with VoiceChannelJoining {
  @override
  Widget build(BuildContext context) {
    final String channelId = widget.channelId;
    final int participantPreviewCount = widget.participantPreviewCount;
    final bool joining = isJoining(channelId);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final conversations = ref.watch(
      dmViewModelProvider.select((s) => s.conversations),
    );
    final DmConversation? dm = findDmById(conversations, channelId);
    final String headline = dm == null
        ? l10n.dmVoiceFullscreenTitle
        : dmConversationDisplayName(l10n, dm);
    final bool canJoinVoice = dm != null && canStartDmCall(dm);

    return VoiceJoinEmptyState(
      childBuilder: (VoiceJoinEmptyLayout layout) => <Widget>[
        VoiceJoinEmptyMark(
          layout: layout,
          child: _buildMarkChild(context, dm, layout.iconSize),
        ),
        VoiceJoinEmptyTitle(title: headline, layout: layout),
        if (participantPreviewCount > 0)
          VoiceJoinEmptySubtitle(
            text: l10n.voiceChannelParticipantCount(participantPreviewCount),
          ),
        VoiceChannelJoinButton(
          label: l10n.voiceCallJoin,
          disabledTooltip: canJoinVoice
              ? null
              : l10n.directVoiceCallNotEligible,
          isLoading: joining,
          onPressed: canJoinVoice && !joining
              ? () =>
                    unawaited(joinChannel(guildId: null, channelId: channelId))
              : null,
        ),
        VoiceE2eeIndicator(
          guildId: null,
          channelId: channelId,
          variant: VoiceE2eeIndicatorVariant.call,
          includeTopPadding: false,
        ),
      ],
    );
  }

  Widget _buildMarkChild(
    BuildContext context,
    DmConversation? dm,
    double iconSize,
  ) {
    if (dm == null) {
      return PhosphorIcon(
        PhosphorIconsFill.phone,
        size: iconSize,
        color: voiceJoinEmptyMarkForeground(context),
      );
    }
    if (dm.isGroup) {
      return GroupDmAvatar.conversation(dm, size: iconSize);
    }
    return ClipOval(
      child: SizedBox(
        width: iconSize,
        height: iconSize,
        child: FluxerAvatar.user(
          fallbackText: dm.recipientName,
          userId: dm.recipientId,
          imageUrl: FluxerMediaUrl.userAvatar(
            userId: dm.recipientId,
            hash: dm.recipientAvatar,
            animated: true,
          ),
          status: dm.recipientStatus,
          size: iconSize,
          showStatus: false,
        ),
      ),
    );
  }
}
