import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_avatar.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/guild_channel_row.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class ChannelSearchResultGroupHeader extends ConsumerWidget {
  const ChannelSearchResultGroupHeader({
    required this.channelId,
    required this.showGuildMeta,
    required this.onTap,
    this.isFirst = false,
    this.fallbackDm,
    super.key,
  });

  final String channelId;
  final bool showGuildMeta;
  final VoidCallback onTap;
  final bool isFirst;
  final DmConversation? fallbackDm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Channel? stored = ref.watch(channelByIdProvider(channelId)).value;
    final DmConversation? dm = stored == null || stored.guildId.isEmpty
        ? findDmById(
                ref.watch(dmViewModelProvider.select((s) => s.conversations)),
                channelId,
              ) ??
              fallbackDm
        : null;
    final Channel? channel =
        stored ??
        (dm == null
            ? null
            : Channel(
                id: dm.id,
                guildId: '',
                name: dm.name ?? '',
                type: ChannelType.fromWire(dm.type),
              ));
    if (channel == null) {
      return const SizedBox.shrink();
    }

    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Guild? guild = _resolveGuild(ref, channel.guildId);
    final bool showGuild = showGuildMeta && guild != null;
    final String channelName = _resolveChannelName(
      l10n: l10n,
      channel: channel,
      dm: dm,
      ref: ref,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(8, isFirst ? 8 : 16, 8, 8),
      child: Semantics(
        header: true,
        button: true,
        label: showGuild ? '${guild.name}, $channelName' : channelName,
        excludeSemantics: true,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Row(
                children: <Widget>[
                  if (!showGuild) _buildChannelIcon(context, channel, dm),
                  Expanded(
                    child: showGuild
                        ? ChannelSearchGuildChannelRow(
                            guild: guild,
                            channel: channel,
                            channelName: channelName,
                          )
                        : Text(
                            channelName,
                            style: context.textStyles.bodySmall.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.colors.textPrimary,
                            ),
                            maxLines: 1,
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

  Guild? _resolveGuild(WidgetRef ref, String guildId) {
    if (guildId.isEmpty) {
      return null;
    }
    for (final Guild guild in ref.watch(guildListViewModelProvider).guilds) {
      if (guild.id == guildId) {
        return guild;
      }
    }
    return null;
  }

  Widget _buildChannelIcon(
    BuildContext context,
    Channel channel,
    DmConversation? dm,
  ) {
    if (dm != null && dm.isGroup) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: GroupDmAvatar.conversation(dm, size: 20),
      );
    }
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChannelIcon(
        type: channel.type,
        color: context.colors.textPrimaryMuted,
      ),
    );
  }

  String _resolveChannelName({
    required FluxerLocalizations l10n,
    required Channel channel,
    required DmConversation? dm,
    required WidgetRef ref,
  }) {
    if (dm != null) {
      return dm.displayNameWith(
        null,
        l10n: l10n,
        currentUserId: ref.watch(currentUserIdProvider),
      );
    }
    return channel.name;
  }
}
