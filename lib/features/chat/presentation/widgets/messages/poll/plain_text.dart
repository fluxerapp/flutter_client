import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/utils/messages/accessibility_summary.dart';
import 'package:fluxer_app/features/chat/utils/messages/content_stripper.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';
import 'package:fluxer_app/features/guilds/providers/role_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';

String watchPollPlainText(
  WidgetRef ref,
  FluxerLocalizations l10n,
  String text, {
  String? channelId,
  bool readSpoilers = false,
}) {
  final Map<String, String> userNames = <String, String>{
    for (final String id in messageMentionIds(
      text,
      MessageContentPatterns.userMention,
    ))
      id: watchMentionUserDisplayName(
        ref: ref,
        userId: id,
        channelId: channelId,
      ),
  };
  final Map<String, String> roleNames = <String, String>{
    for (final String id in messageMentionIds(
      text,
      MessageContentPatterns.roleMention,
    ))
      if (ref.watch(roleByIdProvider(id).select((async) => async.value?.name))
          case final String name)
        id: name,
  };
  final Map<String, String> channelNames = <String, String>{
    for (final String id in messageMentionIds(
      text,
      MessageContentPatterns.channelMention,
    ))
      if (ref.watch(
            channelByIdProvider(id).select((async) => async.value?.name),
          )
          case final String name)
        id: name,
  };
  return pollPlainText(
    text,
    l10n,
    userName: (String id) => userNames[id],
    roleName: (String id) => roleNames[id],
    channelName: (String id) => channelNames[id],
    readSpoilers: readSpoilers,
  );
}
