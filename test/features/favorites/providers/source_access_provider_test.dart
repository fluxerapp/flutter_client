import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/favorites/providers/source_access_provider.dart';

import '../../../helpers/open_test_database.dart';

Future<bool> _openable(
  FluxerDatabase db,
  String channelId, {
  bool? canView,
}) async {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      channelUnreadCanViewProvider.overrideWith(
        (Ref ref, String id) => canView,
      ),
    ],
  );
  addTearDown(container.dispose);
  final ProviderSubscription<bool> sub = container.listen(
    favoriteSourceOpenableProvider(channelId),
    (_, _) {},
  );
  await Future<void>.delayed(const Duration(milliseconds: 20));
  return sub.read();
}

void main() {
  test('a channel the app does not know cannot be opened', () async {
    final FluxerDatabase db = openTestDatabase();
    addTearDown(db.close);
    expect(await _openable(db, 'missing', canView: true), isFalse);
  });

  test('a known DM can be opened', () async {
    final FluxerDatabase db = openTestDatabase();
    addTearDown(db.close);
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(id: 'dm', guildId: '', name: ''),
    );
    expect(await _openable(db, 'dm'), isTrue);
  });

  test('a guild channel needs permission to view it', () async {
    final FluxerDatabase db = openTestDatabase();
    addTearDown(db.close);
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(id: 'text', guildId: 'guild', name: 'text'),
    );
    expect(await _openable(db, 'text', canView: true), isTrue);
    expect(await _openable(db, 'text', canView: false), isFalse);
    expect(await _openable(db, 'text'), isFalse);
  });
}
