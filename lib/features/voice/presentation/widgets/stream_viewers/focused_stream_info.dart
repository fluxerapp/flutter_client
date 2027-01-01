import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_anchor.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_viewers_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceFocusedStreamInfo extends ConsumerWidget {
  const VoiceFocusedStreamInfo({this.color = Colors.white, super.key});

  static const double kMaxWidth = 416;

  static const double _kHeight = 32;
  static const double _kAvatarSize = 20;
  static const int _kAvatarsMax = 5;
  static const double _kGap = 8;
  static const double _kStreamerGap = 6;

  final Color color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? pinned = ref.watch(
      voiceCallLayoutProvider.select(
        (VoiceCallLayoutState s) => s.pinnedTileId,
      ),
    );
    final ({String identity, VoiceParticipantTileSource source})? tile =
        pinned == null ? null : parseVoiceParticipantTileId(pinned);
    if (tile == null || tile.source != VoiceParticipantTileSource.screenShare) {
      return const SizedBox.shrink();
    }
    final VoiceState? stream = ref.watch(
      voiceStateForConnectionProvider(tile.identity),
    );
    if (stream == null || !stream.selfStream) {
      return const SizedBox.shrink();
    }
    final GuildUserDisplay? streamer = watchGuildScopedUserDisplay(
      ref: ref,
      userId: stream.userId,
      guildId: stream.guildId,
      currentUserId: ref.watch(currentUserIdProvider),
    );
    final String name = streamer?.displayName ?? stream.userId;
    final StreamViewers viewers = ref.watch(
      streamViewersProvider(tile.identity),
    );
    return SizedBox(
      height: _kHeight,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: _kGap,
        children: <Widget>[
          Flexible(
            child: MergeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: _kStreamerGap,
                children: <Widget>[
                  ExcludeSemantics(
                    child: FluxerAvatar.user(
                      userId: stream.userId,
                      imageUrl: streamer?.avatarUrl,
                      fallbackText: name,
                      avatarColor: streamer?.avatarColor,
                      size: _kAvatarSize,
                      showStatus: false,
                    ),
                  ),
                  Flexible(
                    child: Text(
                      FluxerLocalizations.of(context).voiceA11yScreenOf(name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.bodyMedium.copyWith(
                        color: color,
                        fontSize: 14,
                        height: 20 / 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!viewers.isEmpty)
            VoiceStreamViewersAnchor(
              stream: stream,
              viewers: viewers,
              builder: (_, _) => FluxerAvatarStack(
                size: _kAvatarSize,
                avatars: <Widget>[
                  for (final VoiceChannelParticipantData person
                      in viewers.people.take(_kAvatarsMax))
                    _ViewerAvatar(person: person, guildId: stream.guildId),
                  if (viewers.count > _kAvatarsMax)
                    _MoreViewers(count: viewers.count - _kAvatarsMax),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ViewerAvatar extends ConsumerWidget {
  const _ViewerAvatar({required this.person, required this.guildId});

  final VoiceChannelParticipantData person;
  final String? guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GuildUserDisplay? display = watchGuildScopedUserDisplay(
      ref: ref,
      userId: person.userId,
      guildId: guildId,
      currentUserId: ref.watch(currentUserIdProvider),
    );
    return FluxerAvatar.user(
      userId: person.userId,
      imageUrl: display?.avatarUrl,
      fallbackText: display?.displayName ?? person.user?.username,
      avatarColor: display?.avatarColor,
      size: VoiceFocusedStreamInfo._kAvatarSize,
      showStatus: false,
    );
  }
}

class _MoreViewers extends StatelessWidget {
  const _MoreViewers({required this.count});

  static const double _kFontSize = 10;

  final int count;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: context.colors.backgroundModifierSelected,
    ),
    child: Center(
      child: Text(
        '+$count',
        style: context.textStyles.smallText.copyWith(
          fontSize: _kFontSize,
          fontWeight: FontWeight.w600,
          color: context.colors.textSecondary,
        ),
      ),
    ),
  );
}
