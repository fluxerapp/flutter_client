import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/mature_content/utils/content_warning_utils.dart';
import 'package:fluxer_app/features/search/domain/query.dart';

bool isMatureSearchChannel({
  required Channel channel,
  required Guild? guild,
  Channel? parentCategory,
}) {
  if (channel.nsfw) {
    return true;
  }
  return isGatedMatureContent(
    resolveMatureGateContext(
      channel: channel,
      guild: guild,
      parentCategory: parentCategory,
    ),
  );
}

MessageSearchQuery applyMatureContentToSearchQuery(
  MessageSearchQuery query, {
  required bool matureAllowed,
  required bool includeNsfw,
}) {
  final bool? requested = query.parsed.includeNsfw;
  if (!matureAllowed) {
    if (requested ?? false) {
      return query.copyWith(parsed: query.parsed.copyWith(includeNsfw: false));
    }
    return query;
  }
  if (!includeNsfw || (requested ?? false)) {
    return query;
  }
  return query.copyWith(parsed: query.parsed.copyWith(includeNsfw: true));
}

Future<bool> shouldIncludeNsfwInSearch(
  db.FluxerDatabase database,
  MessageSearchQuery query, {
  required String channelId,
  required String? guildId,
}) async {
  final Guild? guild = await _loadGuild(
    database,
    _firstNonBlank(query.guildId, guildId),
  );
  if (guild?.nsfw ?? false) {
    return true;
  }
  if (await _isMatureChannel(database, channelId, fallbackGuild: guild)) {
    return true;
  }
  for (final String filterChannelId in query.parsed.channelIds) {
    if (filterChannelId != channelId &&
        await _isMatureChannel(
          database,
          filterChannelId,
          fallbackGuild: guild,
        )) {
      return true;
    }
  }
  return false;
}

String? _firstNonBlank(String? first, String? second) {
  for (final String? value in <String?>[first?.trim(), second?.trim()]) {
    if (value != null && value.isNotEmpty) {
      return value;
    }
  }
  return null;
}

Future<Guild?> _loadGuild(db.FluxerDatabase database, String? id) async {
  if (id == null || id.isEmpty) {
    return null;
  }
  final db.Server? row = await database.guildDao.getServerById(id);
  return row == null ? null : Guild.fromRow(row);
}

Future<bool> _isMatureChannel(
  db.FluxerDatabase database,
  String channelId, {
  Guild? fallbackGuild,
}) async {
  final db.Channel? row = await database.channelDao.getChannelById(channelId);
  if (row == null) {
    return false;
  }
  final Channel channel = Channel.fromRow(row);
  final Guild? guild =
      fallbackGuild != null && fallbackGuild.id == channel.guildId
      ? fallbackGuild
      : await _loadGuild(database, channel.guildId);
  return isMatureSearchChannel(
    channel: channel,
    guild: guild,
    parentCategory: await _parentCategory(database, channel.parentId),
  );
}

Future<Channel?> _parentCategory(
  db.FluxerDatabase database,
  String? parentId,
) async {
  if (parentId == null) {
    return null;
  }
  final db.Channel? row = await database.channelDao.getChannelById(parentId);
  if (row == null) {
    return null;
  }
  final Channel parent = Channel.fromRow(row);
  return parent.isCategory ? parent : null;
}
