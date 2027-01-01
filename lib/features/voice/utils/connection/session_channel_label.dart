import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

typedef VoiceChannelLabel = ({String channel, String? guild});

extension VoiceChannelLabelText on VoiceChannelLabel {
  String get text => guild == null ? channel : '$channel / $guild';
}

VoiceChannelLabel watchVoiceChannelLabel(
  WidgetRef ref,
  FluxerLocalizations l10n, {
  required String? guildId,
  required String channelId,
}) {
  if (guildId == null || guildId.isEmpty) {
    final String? name = ref.watch(
      dmViewModelProvider.select((DmViewState s) {
        final DmConversation? dm = findDmById(s.conversations, channelId);
        return dm == null ? null : dmConversationDisplayName(l10n, dm);
      }),
    );
    return (channel: name ?? channelId, guild: null);
  }
  final String? channel = ref.watch(
    channelListViewModelProvider.select(
      (ChannelListState s) => findChannelById(s, channelId)?.name,
    ),
  );
  final String? guild = ref.watch(
    guildListViewModelProvider.select(
      (GuildListViewState s) =>
          s.guilds.where((Guild g) => g.id == guildId).firstOrNull?.name,
    ),
  );
  return (channel: channel ?? channelId, guild: guild ?? '');
}
