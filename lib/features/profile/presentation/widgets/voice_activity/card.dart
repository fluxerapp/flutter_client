import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart' show RoutePaths;
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/features/ui/voice/voice_stream_preview_tile.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/watch_participant_stream.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

class UserProfileVoiceActivityCard extends ConsumerWidget {
  const UserProfileVoiceActivityCard({
    required this.voiceState,
    this.onNavigate,
    super.key,
  });

  final VoiceState voiceState;
  final VoidCallback? onNavigate;

  static const double _kPaddingBlock = 12;
  static const double _kPaddingInline = 14;
  static const double _kGap = 12;
  static const double _kAvatarSize = 20;
  static const int _kMaxAvatars = 5;
  static const double _kContextIconSize = 16;
  static const double _kCaretSize = 12;

  String get _channelId => voiceState.channelId ?? '';

  void _open(BuildContext context) {
    final String? guildId = voiceState.guildId;
    navigateToContent(
      context,
      guildId == null
          ? RoutePaths.dmChannel(_channelId)
          : RoutePaths.guildChannel(guildId, _channelId),
    );
    onNavigate?.call();
  }

  Future<bool> _ensureConnected(
    BuildContext context,
    WidgetRef ref, {
    required bool connected,
  }) async {
    if (connected) {
      return true;
    }
    final VoiceJoinResult result = await joinVoiceChannelWithConfirmation(
      ref: ref,
      guildId: voiceState.guildId,
      channelId: _channelId,
      context: context,
      skipConfirmation: true,
    );
    return result == VoiceJoinResult.succeeded && context.mounted;
  }

  Future<void> _joinOrOpen(
    BuildContext context,
    WidgetRef ref, {
    required bool connected,
  }) async {
    if (await _ensureConnected(context, ref, connected: connected) &&
        context.mounted) {
      _open(context);
    }
  }

  Future<void> _watch(BuildContext context, WidgetRef ref) async {
    if (await watchParticipantStream(
      context,
      ref,
      voice: voiceState,
      guildId: voiceState.guildId,
      channelId: _channelId,
    )) {
      onNavigate?.call();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? guildId = voiceState.guildId;
    final List<VoiceState> participants = guildId == null
        ? ref.watch(voiceStatesInPrivateChannelProvider(_channelId))
        : ref.watch(voiceStatesInChannelProvider(guildId, _channelId));
    final List<String> participantIds = <String>{
      voiceState.userId,
      for (final VoiceState state in participants) state.userId,
    }.toList(growable: false);
    final VoiceState? self = ref.watch(activeSelfVoiceStateProvider);
    final bool connected =
        self != null &&
        self.channelId == _channelId &&
        self.guildId == voiceState.guildId;
    final bool streaming = voiceState.selfStream;
    final bool stage =
        guildId != null &&
        ref
            .read(stageChannelIndexProvider(readAccountUserId(ref)))
            .isStage(_channelId);
    final bool canJoin =
        connected ||
        guildId == null ||
        (ref.watch(voiceJoinEligibilityProvider(_channelId)).value?.canJoin ??
            true);
    final String tileId = voiceParticipantTileId(
      voice: voiceState,
      userId: voiceState.userId,
      source: VoiceParticipantTileSource.screenShare,
    );
    final bool watching =
        connected &&
        ref.watch(
          voiceScreenShareWatchTileProvider.select(
            (Set<String> ids) => ids.contains(tileId),
          ),
        );
    final TextStyle labelStyle = context.textStyles.bodySmall.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: streaming ? colors.statusDanger : colors.textPrimary,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: layout.radiusMd,
        border: Border.all(color: colors.borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: _kPaddingInline,
          vertical: _kPaddingBlock,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text(
                  streaming
                      ? l10n.userProfileVoiceStreaming
                      : stage
                      ? l10n.stageInAStage
                      : l10n.userProfileVoiceInVoice,
                  style: labelStyle,
                ),
                if (streaming) ...<Widget>[
                  SizedBox(width: layout.s2),
                  const FluxerLiveBadge(),
                ],
              ],
            ),
            SizedBox(height: layout.s1),
            _VoiceActivityContext(voiceState: voiceState),
            if (participantIds.isNotEmpty) ...<Widget>[
              const SizedBox(height: _kGap),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FluxerAvatarStack(
                  size: _kAvatarSize,
                  maxVisible: _kMaxAvatars,
                  avatars: <Widget>[
                    for (final String id in participantIds)
                      _ParticipantAvatar(userId: id, size: _kAvatarSize),
                  ],
                ),
              ),
            ],
            if (streaming) ...<Widget>[
              const SizedBox(height: _kGap),
              VoiceStreamPreviewTile(
                previewUrl: buildViewerStreamPreviewUrl(
                  baseUrl: ref.watch(fluxerBaseUrlProvider),
                  voice: voiceState,
                  isScreenShareTile: true,
                ),
                isWatching: watching,
                onWatch: canJoin ? () => _watch(context, ref) : null,
              ),
            ],
            const SizedBox(height: _kGap),
            _maybeTooltip(
              message: canJoin
                  ? null
                  : stage
                  ? l10n.stageCantJoin
                  : l10n.userProfileVoiceCannotJoin,
              child: FluxerButton.primary(
                label: switch ((stage, connected)) {
                  (true, true) => l10n.stageOpen,
                  (true, false) => l10n.stageJoin,
                  (false, true) => l10n.userProfileVoiceOpen,
                  (false, false) => l10n.userProfileVoiceJoin,
                },
                icon: stage
                    ? ChannelIcon.iconDataFor(ChannelType.guildStageVoice)
                    : PhosphorIconsFill.phone,
                size: FluxerButtonSize.compact,
                onPressedAsync: canJoin
                    ? () => _joinOrOpen(context, ref, connected: connected)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _maybeTooltip({required String? message, required Widget child}) {
  if (message == null) {
    return child;
  }
  return FluxerTooltip(
    message: message,
    maxWidth: FluxerTooltipMaxWidth.xl,
    child: child,
  );
}

class _VoiceActivityContext extends ConsumerWidget {
  const _VoiceActivityContext({required this.voiceState});

  final VoiceState voiceState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final layout = context.layout;
    final TextStyle nameStyle = context.textStyles.bodySmall.copyWith(
      fontSize: 13,
      color: colors.textPrimaryMuted,
    );
    final String? guildId = voiceState.guildId;
    final String channelId = voiceState.channelId ?? '';
    if (guildId == null) {
      return Row(
        children: <Widget>[
          PhosphorIcon(
            PhosphorIconsFill.phone,
            size: UserProfileVoiceActivityCard._kContextIconSize,
            color: colors.textTertiary,
          ),
          SizedBox(width: layout.s1),
          Text(
            FluxerLocalizations.of(context).userProfileVoiceActivityCall,
            style: nameStyle,
          ),
        ],
      );
    }
    final Guild? guild = ref.watch(guildByIdProvider(guildId)).value;
    final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
    return Row(
      children: <Widget>[
        if (guild != null) ...<Widget>[
          FluxerGuildIconAvatar(
            name: guild.name,
            imageUrl: FluxerMediaUrl.guildIcon(
              guildId: guild.id,
              hash: guild.icon,
            ),
            isCircle: true,
            size: UserProfileVoiceActivityCard._kContextIconSize,
          ),
          SizedBox(width: layout.s1),
          Flexible(
            child: Text(
              guild.name,
              style: nameStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: layout.s1),
          PhosphorIcon(
            PhosphorIconsBold.caretRight,
            size: UserProfileVoiceActivityCard._kCaretSize,
            color: colors.textTertiary,
          ),
          SizedBox(width: layout.s1),
        ],
        ChannelIcon(
          type: channel?.type ?? ChannelType.guildVoice,
          channel: channel,
          size: UserProfileVoiceActivityCard._kContextIconSize,
          color: colors.textTertiary,
        ),
        SizedBox(width: layout.s1),
        Flexible(
          child: Text(
            channel?.name ?? '',
            style: nameStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _ParticipantAvatar extends ConsumerWidget {
  const _ParticipantAvatar({required this.userId, required this.size});

  final String userId;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db.User? user = ref.watch(userRowProvider(userId)).value;
    return FluxerAvatar.user(
      userId: userId,
      imageUrl: FluxerMediaUrl.userAvatar(userId: userId, hash: user?.avatar),
      fallbackText: user?.globalName ?? user?.username,
      avatarColor: user?.avatarColor,
      showStatus: false,
      size: size,
    );
  }
}
