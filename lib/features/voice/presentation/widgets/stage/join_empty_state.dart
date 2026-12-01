import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/ui/voice/voice_channel_join_button.dart';
import 'package:fluxer_app/features/voice/domain/stage_counts.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_join_empty_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageJoinEmptyState extends ConsumerWidget {
  const VoiceStageJoinEmptyState({
    required this.guildId,
    required this.channel,
    super.key,
  });

  static const int _kTitleMaxLines = 4;

  final String guildId;
  final Channel channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String channelId = channel.id;
    final StageInstance? instance = ref.watch(stageInstanceProvider(channelId));
    final StageCounts counts = ref.watch(stageCountsProvider(channelId));
    final bool ended = ref.watch(stageHasEndedProvider(channelId));
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(channelId),
    );
    final bool canJoin =
        (ref.watch(voiceJoinEligibilityProvider(channelId)).value?.canJoin ??
            true) &&
        permissions.canConnect;
    final bool joinInProgress = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isConnecting && s.channelId == channelId,
      ),
    );
    final String? joinError = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.errorMessage),
    );
    final int? effectivePermissionBits = ref.watch(
      channelPermissionCacheProvider(
        watchAccountUserId(ref),
      ).select((m) => m[channelId]),
    );
    final String stateText =
        instance?.topic ?? (ended ? l10n.stageEnded : l10n.stageNotStarted);
    return VoiceJoinEmptyState(
      childBuilder: (VoiceJoinEmptyLayout layout) => <Widget>[
        VoiceJoinEmptyMark(
          layout: layout,
          child: ChannelIcon(
            type: channel.type,
            channel: channel,
            effectivePermissionBits: effectivePermissionBits,
            size: layout.iconSize,
            color: voiceJoinEmptyMarkForeground(context),
          ),
        ),
        VoiceJoinEmptyTitle(
          title: stateText,
          layout: layout,
          maxLines: _kTitleMaxLines,
        ),
        if (instance != null || counts.listenerCount > 0)
          VoiceJoinEmptySubtitle(
            text: l10n.stageListeningCount(counts.listenerCount),
          ),
        if (instance == null && permissions.canModerate)
          VoiceJoinEmptySubtitle(text: l10n.stageNotStartedModeratorHint),
        if (joinError != null) VoiceJoinErrorBanner(message: joinError),
        VoiceChannelJoinButton(
          label: l10n.stageJoin,
          isLoading: joinInProgress,
          disabledTooltip: canJoin
              ? (joinInProgress ? l10n.voiceChannelStatusConnecting : null)
              : l10n.voiceChannelNoConnectPermission,
          onPressed: canJoin && !joinInProgress
              ? () => unawaited(
                  joinVoiceChannelWithConfirmation(
                    ref: ref,
                    context: context,
                    guildId: guildId,
                    channelId: channelId,
                    channel: channel,
                  ),
                )
              : null,
        ),
        VoiceJoinEmptySubtitle(text: l10n.stageNotEncrypted),
      ],
    );
  }
}
