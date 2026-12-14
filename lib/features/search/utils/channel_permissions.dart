import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/search/data/channel_pool_loader.dart';
import 'package:fluxer_dart/constants.dart';

const int kSearchRequiredPermissions =
    PermissionBits.viewChannel | PermissionBits.readMessageHistory;

SearchPermissionReader searchPermissionReader(WidgetRef ref) =>
    (String guildId, Iterable<String> channelIds) async {
      final String? userId = accountUserIdOrNull(ref);
      if (userId == null) {
        return const <String, bool>{};
      }
      final ChannelPermissionCache cache = ref.read(
        channelPermissionCacheProvider(userId).notifier,
      );
      final Set<String> missing = <String>{
        for (final String id in channelIds)
          if (cache.getChannelBits(id) == null) id,
      };
      if (missing.isNotEmpty) {
        try {
          await cache.rebuildGuild(guildId, onlyChannelIds: missing);
        } on Object {
          return const <String, bool>{};
        }
      }
      return <String, bool>{
        for (final String id in channelIds)
          if (cache.getChannelBits(id) case final int bits)
            id: bits & kSearchRequiredPermissions == kSearchRequiredPermissions,
      };
    };
