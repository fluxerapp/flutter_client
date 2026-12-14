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
}
