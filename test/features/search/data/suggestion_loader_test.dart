import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Channel;
import 'package:fluxer_app/features/search/data/suggestion_loader.dart';
import 'package:fluxer_app/features/search/domain/suggestion_mode.dart';

import '../../../helpers/open_test_database.dart';

SearchSuggestionLoader _loader(FluxerDatabase database) =>
    SearchSuggestionLoader(
      database: database,
      memberSearch: () => throw StateError('no member search in this test'),
      uniqueUsernames: true,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('an empty user filter offers nobody in guild scopes', () async {
    final SearchSuggestionLoader loader = _loader(openTestDatabase());
    for (final SearchGuildSuggestionMode mode in <SearchGuildSuggestionMode>[
      SearchGuildSuggestionMode.currentGuild,
      SearchGuildSuggestionMode.allGuilds,
    ]) {
      expect(
        await loader.users(
          mode: mode,
          query: '',
          currentGuildId: 'g1',
          guildIds: const <String>['g1'],
          privateUserIds: const <String>['u1'],
        ),
        isEmpty,
      );
    }
  });

  test('a user id finds that private user in direct messages', () async {
    final FluxerDatabase database = openTestDatabase();
    await database.userDao.upsertUsers(<UsersCompanion>[
      UsersCompanion.insert(id: '123456789012345678', username: 'zed'),
      UsersCompanion.insert(id: '123456789012345679', username: 'amy'),
    ]);
    final users = await _loader(database).users(
      mode: SearchGuildSuggestionMode.none,
      query: '123456789012345679',
      currentGuildId: null,
      guildIds: const <String>[],
      privateUserIds: const <String>[
        '123456789012345678',
        '123456789012345679',
      ],
    );
    expect(users.map((user) => user.username), <String>['amy']);
  });
}
