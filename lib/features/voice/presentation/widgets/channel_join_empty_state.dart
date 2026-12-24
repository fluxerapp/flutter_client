import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/ui/voice/channel_join_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_joining.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/e2ee_indicator.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_empty_state.dart';
import 'package:fluxer_app/features/voice/providers/channel_e2ee_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceChannelJoinEmptyState extends ConsumerStatefulWidget {
  const VoiceChannelJoinEmptyState({
    required this.guildId,
    required this.channelId,
    required this.channel,
    super.key,
  });

  final String guildId;
  final String channelId;
  final Channel? channel;

  @override
  ConsumerState<VoiceChannelJoinEmptyState> createState() =>
      _VoiceChannelJoinEmptyStateState();
}

class _VoiceChannelJoinEmptyStateState
    extends ConsumerState<VoiceChannelJoinEmptyState>
    with VoiceChannelJoining {
  @override
  Widget build(BuildContext context) {
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    final Channel? channel = widget.channel;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final AsyncValue<VoiceJoinEligibility> joinEligibilityAsync = ref.watch(
      voiceJoinEligibilityProvider(channelId),
    );
    final bool canJoinVoice = joinEligibilityAsync.value?.canJoin ?? true;
    final bool connecting = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isConnecting && s.channelId == channelId,
      ),
    );
    final bool joinInProgress = connecting || isJoining(channelId);
    final String? joinError = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.channelId == null || s.channelId == channelId
            ? s.errorMessage
            : null,
      ),
    );
    final int? effectivePermissionBits = channel == null
        ? null
        : ref.watch(
            channelPermissionCacheProvider(
              watchAccountUserId(ref),
            ).select((m) => m[channel.id]),
          );
    final ChannelE2eeStatus e2eeStatus = ref.watch(
      voiceChannelE2eeStatusProvider(
        guildId: guildId,
        channelId: channelId,
        emptyChannelStatus: ChannelE2eeStatus.encrypted,
      ),
    );
    final bool showE2eeIcon =
        channel != null && e2eeStatus == ChannelE2eeStatus.encrypted;
    final String channelName = channel?.name ?? '';

    return VoiceJoinEmptyState(
      childBuilder: (VoiceJoinEmptyLayout layout) => <Widget>[
        VoiceJoinEmptyMark(
          layout: layout,
          child: channel == null
              ? ChannelIcon(
                  type: ChannelType.guildVoice,
                  size: layout.iconSize,
                  color: voiceJoinEmptyMarkForeground(context),
                )
              : ChannelIcon(
                  type: channel.type,
                  channel: channel,
                  effectivePermissionBits: effectivePermissionBits,
                  size: layout.iconSize,
                  color: voiceJoinEmptyMarkForeground(context),
                  e2eeEncrypted: showE2eeIcon,
                ),
        ),
        VoiceJoinEmptyTitle(title: channelName, layout: layout),
        if (joinError != null) VoiceJoinErrorBanner(message: joinError),
        VoiceChannelJoinButton(
          isLoading: joinInProgress,
          disabledTooltip: canJoinVoice
              ? (joinInProgress ? l10n.voiceChannelStatusConnecting : null)
              : l10n.voiceChannelNoConnectPermission,
          onPressed: canJoinVoice && !joinInProgress
              ? () => unawaited(
                  joinChannel(
                    guildId: guildId,
                    channelId: channelId,
                    channel: channel,
                  ),
                )
              : null,
        ),
        VoiceE2eeIndicator(
          guildId: guildId,
          channelId: channelId,
          variant: VoiceE2eeIndicatorVariant.voiceChannel,
          includeTopPadding: false,
        ),
      ],
    );
  }
}
