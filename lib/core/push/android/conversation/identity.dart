import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/background_databases.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/push/android/media/instance_urls.dart';
import 'package:fluxer_app/core/push/notification/localization.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/features/dm/data/conversation_mapper.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/utils/group_dm_display_name.dart';

final class PushConversationIdentity {
  const PushConversationIdentity({this.name, this.iconUrl});

  static const PushConversationIdentity empty = PushConversationIdentity();

  final String? name;
  final String? iconUrl;
}

final class PushConversationContext {
  const PushConversationContext({
    required this.endpoints,
    required this.identity,
  });

  final PushMediaInstanceUrls endpoints;
  final PushConversationIdentity identity;
}

Future<PushConversationContext> loadPushConversationContext(
  Map<String, String> payload, {
  required String title,
}) async {
  final String? accountUserId = payload['target_user_id'];
  final (
    PushMediaInstanceUrls? endpoints,
    PushConversationIdentity identity,
  ) = await (
    withDeviceDatabaseIfReady<PushMediaInstanceUrls>(
      (DeviceDatabase database) =>
          readPushMediaInstanceUrls(database, accountUserId),
    ),
    _loadIdentity(payload, title: title),
  ).wait;
  return PushConversationContext(
    endpoints: endpoints ?? PushMediaInstanceUrls.official(),
    identity: identity,
  );
}

Future<PushConversationIdentity> _loadIdentity(
  Map<String, String> payload, {
  required String title,
}) async {
  if (!isPushGroupDmTitle(title) && isDmPushPayload(payload)) {
    return PushConversationIdentity.empty;
  }
  try {
    return await withAccountDatabaseIfReady<PushConversationIdentity>(
          payload['target_user_id'],
          (FluxerDatabase database) =>
              readPushConversationIdentity(database, payload),
        ) ??
        PushConversationIdentity.empty;
  } on Object {
    return PushConversationIdentity.empty;
  }
}

@visibleForTesting
Future<PushConversationIdentity> readPushConversationIdentity(
  FluxerDatabase database,
  Map<String, String> payload,
) async {
  if (isDmPushPayload(payload)) {
    return await _readGroupDmIdentity(database, payload);
  }
  final String? guildId = payload['guild_id'];
  if (guildId == null) {
    return PushConversationIdentity.empty;
  }
  final Server? guild = await database.guildDao.getServerById(guildId);
  return PushConversationIdentity(
    iconUrl: FluxerMediaUrl.guildIcon(guildId: guildId, hash: guild?.icon),
  );
}

Future<PushConversationIdentity> _readGroupDmIdentity(
  FluxerDatabase database,
  Map<String, String> payload,
) async {
  final String? channelId = resolvePushChannelId(payload);
  if (channelId == null) {
    return PushConversationIdentity.empty;
  }
  final DmChannel? row = await database.dmChannelDao.getDmChannelById(
    channelId,
  );
  if (row == null || !isDmGroupType(row.type)) {
    return PushConversationIdentity.empty;
  }
  final DmConversation conversation = await buildDmConversationFromChannelRow(
    database,
    row,
  );
  return PushConversationIdentity(
    name: resolveGroupDmDisplayName(
      dm: conversation,
      l10n: pushNotificationLocalizations(),
      currentUserId: payload['target_user_id'],
    ),
    iconUrl: FluxerMediaUrl.guildIcon(guildId: channelId, hash: row.icon),
  );
}
