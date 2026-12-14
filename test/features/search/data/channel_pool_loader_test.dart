import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Channel;
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/search/data/channel_pool_loader.dart';
import 'package:fluxer_app/features/search/domain/channel_candidate.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/utils/suggestion_plans.dart';

import '../../../helpers/open_test_database.dart';

Future<void> _channel(
  FluxerDatabase database,
  String id,
  String guildId, {
  ChannelType type = ChannelType.guildText,
  bool? archived,
}) => database.channelDao.upsertChannel(
  ChannelsCompanion.insert(
    id: id,
    guildId: guildId,
    name: id,
    type: Value<int>(type.wireValue),
    threadArchived: Value<bool?>(archived),
  ),
);

List<String> _ids(List<SearchChannelCandidate> candidates) => <String>[
  for (final SearchChannelCandidate candidate in candidates) candidate.id,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('current guild suggestions include its open threads', () async {
    final FluxerDatabase database = openTestDatabase();
    await _channel(
      database,
      'thread-open',
      'g1',
      type: ChannelType.publicThread,
    );
    await _channel(
      database,
      'thread-archived',
      'g1',
      type: ChannelType.publicThread,
      archived: true,
    );
    await _channel(
      database,
      'thread-other',
      'g2',
      type: ChannelType.publicThread,
    );

    final List<SearchChannelCandidate> pool =
        await SearchChannelPoolLoader(database).load(
          plan: searchChannelSuggestionPlan(
            MessageSearchScopeFilter.current,
            currentGuildId: 'g1',
          ),
          hidePersonalInformation: false,
          currentPrivate: const <SearchChannelCandidate>[],
          openPrivate: const <SearchChannelCandidate>[],
          currentGuildId: 'g1',
          currentGuildChannels: const <Channel>[
            Channel(id: 'general', guildId: 'g1', name: 'general'),
          ],
        );

    expect(_ids(pool), <String>['general', 'thread-open']);
  });

  test('all guild suggestions need view and history permissions', () async {
    final FluxerDatabase database = openTestDatabase();
    await _channel(database, 'allowed', 'g2');
    await _channel(database, 'denied', 'g2');
    await _channel(database, 'unknown', 'g2');

    final List<SearchChannelCandidate> pool =
        await SearchChannelPoolLoader(database).load(
          plan: searchChannelSuggestionPlan(
            MessageSearchScopeFilter.allGuilds,
            currentGuildId: 'g1',
          ),
          hidePersonalInformation: false,
          currentPrivate: const <SearchChannelCandidate>[],
          openPrivate: const <SearchChannelCandidate>[],
          currentGuildId: 'g1',
          currentGuildChannels: const <Channel>[
            Channel(id: 'general', guildId: 'g1', name: 'general'),
          ],
          permissions: (String guildId, Iterable<String> ids) async =>
              guildId == 'g2'
              ? const <String, bool>{'allowed': true, 'denied': false}
              : const <String, bool>{},
        );

    expect(_ids(pool), <String>['general', 'allowed']);
  });
}
