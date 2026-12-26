import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';

import '../../../../helpers/chat_view_model_pagination_test_harness.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/seed_contiguous_cache.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const String channelId = 'channel-1';
  const int storedCount = 120;
  const int serverCount = 130;
  final String storedTail = paginationSnowflakeForIndex(storedCount - 1);
  final String serverTail = paginationSnowflakeForIndex(serverCount - 1);

  Future<(ProviderContainer, PaginatingAdapter)> setUpUnreadChannel() async {
    final FluxerDatabase db = openTestDatabase();
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: channelId,
        guildId: 'guild-1',
        name: 'one',
        lastMessageId: Value(serverTail),
      ),
    );
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion(
        channelId: const Value(channelId),
        lastMessageId: Value(storedTail),
        mentionCount: const Value(0),
      ),
    );
    final List<Map<String, Object?>> server = paginationChannelMessages(
      channelId,
      serverCount,
    );
    await seedContiguousCache(db, <MessagesCompanion>[
      for (final Map<String, Object?> row in server.take(storedCount))
        paginationCachedMessage(id: row['id']! as String, channelId: channelId),
    ]);
    final PaginatingAdapter adapter = PaginatingAdapter(
      messagesByChannel: <String, List<Map<String, Object?>>>{
        channelId: server,
      },
    )..networkDown = true;
    final ProviderContainer container = paginationContainer(db, adapter);
    addTearDown(container.dispose);
    return (container, adapter);
  }

  List<String> ids(ProviderContainer container) => <String>[
    for (final Message m in container.read(chatViewModelProvider).messages)
      m.id,
  ];

  test('an unread channel falls back to saved messages', () async {
    final (ProviderContainer container, PaginatingAdapter adapter) =
        await setUpUnreadChannel();

    await container
        .read(chatViewModelProvider.notifier)
        .switchChannel(channelId);
    await paginationFlushAsync();

    ChatViewState state = container.read(chatViewModelProvider);
    expect(ids(container).last, storedTail);
    expect(state.messageLoadFailed, isFalse);
    expect(state.isLoading, isFalse);
    expect(state.hasMoreNewerMessages, isTrue);

    adapter.networkDown = false;
    container.read(gatewayDeviceOfflineProvider.notifier)
      ..setOffline(value: true)
      ..setOffline(value: false);
    await paginationFlushAsync();
    await paginationFlushAsync();

    state = container.read(chatViewModelProvider);
    expect(state.messageLoadFailed, isFalse);
    expect(state.isSyncingMessages, isFalse);
    expect(state.messages, isNotEmpty);
  });

  test('a known offline device shows saved messages and older pages', () async {
    final (ProviderContainer container, _) = await setUpUnreadChannel();
    container
        .read(gatewayDeviceOfflineProvider.notifier)
        .setOffline(value: true);
    final ChatViewModel vm = container.read(chatViewModelProvider.notifier);

    await vm.switchChannel(channelId);
    await paginationFlushAsync();
    final List<String> opened = ids(container);
    expect(opened.last, storedTail);

    await vm.loadMore();
    await paginationFlushAsync();
    final List<String> older = ids(container);
    expect(older.length, greaterThan(opened.length));
    expect(older.last, storedTail);
    expect(container.read(chatViewModelProvider).messageLoadFailed, isFalse);
  });
}
