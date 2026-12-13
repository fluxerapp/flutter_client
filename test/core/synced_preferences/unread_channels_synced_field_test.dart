import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/synced_preferences/fields/unread_channels_synced_field.dart';

import '../../helpers/open_test_database.dart';

const int _kTextChannelType = 0;
const int _kPublicThreadType = 11;

final Provider<UnreadChannelsSyncedField> _fieldProvider =
    Provider<UnreadChannelsSyncedField>(UnreadChannelsSyncedField.new);

void main() {
  late FluxerDatabase db;
  late UnreadChannelsSyncedField field;

  Future<void> insertChannel(String id, int type) =>
      db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: id,
          guildId: 'guild-1',
          name: id,
          type: Value(type),
        ),
      );

  Future<Map<String, bool>> collapsedRows() async => <String, bool>{
    for (final NotificationUnreadCollapsedData row
        in await db.notificationDao.getUnreadCollapsedRows())
      row.channelId: row.isCollapsed,
  };

  setUp(() async {
    db = openTestDatabase();
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    field = container.read(_fieldProvider);
    await insertChannel('text', _kTextChannelType);
    await insertChannel('thread', _kPublicThreadType);
  });

  test('leaves locally collapsed threads out of the synced value', () async {
    await db.notificationDao.upsertUnreadCollapsed(
      channelId: 'text',
      isCollapsed: true,
    );
    await db.notificationDao.upsertUnreadCollapsed(
      channelId: 'thread',
      isCollapsed: true,
    );
    await db.notificationDao.upsertUnreadCollapsed(
      channelId: 'unknown',
      isCollapsed: true,
    );

    final UnreadChannelsLocalState local = await field.readLocalValue();

    expect(local.collapsedChannelIds, <String>['text', 'unknown']);
  });

  test('keeps locally collapsed threads when remote state applies', () async {
    await db.notificationDao.upsertUnreadCollapsed(
      channelId: 'text',
      isCollapsed: true,
    );
    await db.notificationDao.upsertUnreadCollapsed(
      channelId: 'thread',
      isCollapsed: true,
    );

    await field.applyRemote(
      const UnreadChannelsLocalState(collapsedChannelIds: <String>['other']),
    );

    expect(await collapsedRows(), <String, bool>{
      'text': false,
      'thread': true,
      'other': true,
    });
  });

  test('ignores remote collapse for sync-excluded threads', () async {
    await db.notificationDao.upsertUnreadCollapsed(
      channelId: 'thread',
      isCollapsed: false,
    );

    await field.applyRemote(
      const UnreadChannelsLocalState(collapsedChannelIds: <String>['thread']),
    );

    expect(await collapsedRows(), <String, bool>{'thread': false});
  });
}
