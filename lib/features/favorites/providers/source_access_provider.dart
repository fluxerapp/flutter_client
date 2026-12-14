import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart'
    show ProviderFamily, StreamProviderFamily;
import 'package:fluxer_app/core/database/fluxer_database.dart' as drift_db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';

final StreamProviderFamily<drift_db.Channel?, String> _sourceChannelProvider =
    StreamProvider.autoDispose.family<drift_db.Channel?, String>(
      (Ref ref, String channelId) => ref
          .watch(fluxerDatabaseProvider)
          .channelDao
          .watchChannelById(channelId),
    );

final ProviderFamily<bool, String> favoriteSourceOpenableProvider = Provider
    .autoDispose
    .family<bool, String>((Ref ref, String channelId) {
      final drift_db.Channel? channel = ref
          .watch(_sourceChannelProvider(channelId))
          .value;
      if (channel == null) {
        return false;
      }
      if (channel.guildId.isEmpty) {
        return true;
      }
      return ref.watch(channelUnreadCanViewProvider(channelId)) ?? false;
    });
