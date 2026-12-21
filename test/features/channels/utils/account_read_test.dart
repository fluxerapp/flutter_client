import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/channels/providers/read_state_repository_provider.dart';
import 'package:fluxer_app/features/channels/utils/account_read.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/open_test_database.dart';

String _snowflake(int hour) =>
    ((DateTime.utc(2026, 5, 6, hour).millisecondsSinceEpoch -
                kSnowflakeEpochMs) <<
            22)
        .toString();

class _AckRecorder implements HttpClientAdapter {
  final Map<String, String> acked = <String, String>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final Object? data = options.data;
    final Map<String, Object?> body =
        jsonDecode(data is String ? data : jsonEncode(data))
            as Map<String, Object?>;
    for (final Object? entry in body['read_states']! as List<Object?>) {
      final Map<String, Object?> state = entry! as Map<String, Object?>;
      acked[state['channel_id']! as String] = state['message_id']! as String;
    }
    return ResponseBody.fromString('', 204, statusMessage: 'No Content');
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('marks unread DMs and community channels of the account read', () async {
    final FluxerDatabase db = openTestDatabase();
    addTearDown(db.close);
    final _AckRecorder recorder = _AckRecorder();
    final FluxerClient client = FluxerClient(
      Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
        ..httpClientAdapter = recorder,
    );
    await db.dmChannelDao.upsertDmChannels(<DmChannelsCompanion>[
      DmChannelsCompanion.insert(
        id: 'dm-unread',
        recipientId: 'u2',
        lastMessageId: Value(_snowflake(12)),
      ),
      DmChannelsCompanion.insert(
        id: 'dm-read',
        recipientId: 'u3',
        lastMessageId: Value(_snowflake(9)),
      ),
    ]);
    await db.guildDao.upsertServers(<ServersCompanion>[
      ServersCompanion.insert(id: 'g1', name: 'Guild'),
      ServersCompanion.insert(
        id: 'g2',
        name: 'Gone',
        unavailable: const Value(true),
      ),
    ]);
    await db.channelDao.upsertChannels(<ChannelsCompanion>[
      ChannelsCompanion.insert(
        id: 'c1',
        guildId: 'g1',
        name: 'general',
        lastMessageId: Value(_snowflake(11)),
      ),
      ChannelsCompanion.insert(
        id: 'c2',
        guildId: 'g2',
        name: 'hidden',
        lastMessageId: Value(_snowflake(11)),
      ),
    ]);
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value('dm-read'),
        lastMessageId: Value(_snowflake(9)),
        mentionCount: const Value(0),
      ),
    );
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(db),
        fluxerClientProvider.overrideWithValue(client),
        readStateRepositoryProvider.overrideWithValue(
          ReadStateRepository(client, db),
        ),
      ],
    );
    addTearDown(container.dispose);

    await markAccountRead(container);
    await pumpEventQueue();

    expect(recorder.acked, <String, String>{
      'dm-unread': _snowflake(12),
      'c1': _snowflake(11),
    });
    expect(
      (await db.readStateDao.getReadState('c1'))?.lastMessageId,
      _snowflake(11),
    );
  });
}
