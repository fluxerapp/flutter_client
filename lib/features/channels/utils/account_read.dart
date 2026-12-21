import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/providers/read_state_repository_provider.dart';
import 'package:fluxer_app/features/guilds/utils/guild_settings_actions.dart';

const int _kAckBatchSize = 100;

Future<void> markAccountRead(ProviderContainer container) async {
  try {
    final FluxerDatabase db = container.read(fluxerDatabaseProvider);
    final ReadStateRepository readStates = container.read(
      readStateRepositoryProvider,
    );
    await markGuildsAsRead(
      <String>[
        for (final Server guild in await db.guildDao.getServers())
          if (!guild.unavailable) guild.id,
      ],
      db,
      container.read(fluxerClientProvider),
    );
    final List<String> dmIds = await _unreadDmIds(db);
    for (int start = 0; start < dmIds.length; start += _kAckBatchSize) {
      await readStates.ackLatestBulk(dmIds.skip(start).take(_kAckBatchSize));
    }
  } on Object catch (e, st) {
    talker.warning('[AccountRead] Failed to mark the account read: $e', st);
  }
}

Future<List<String>> _unreadDmIds(FluxerDatabase db) async {
  final List<DmChannel> dms = await db.dmChannelDao.getDmChannels();
  final Map<String, ReadState> readStates = <String, ReadState>{
    for (final ReadState state in await db.readStateDao.getReadStatesFor(
      <String>[for (final DmChannel dm in dms) dm.id],
    ))
      state.channelId: state,
  };
  return <String>[
    for (final DmChannel dm in dms)
      if (_unread(dm, readStates[dm.id])) dm.id,
  ];
}

bool _unread(DmChannel dm, ReadState? state) =>
    dm.unreadCount > 0 ||
    state == null ||
    state.mentionCount > 0 ||
    state.manual ||
    compareSnowflakeIds(dm.lastMessageId, state.lastMessageId) > 0;
