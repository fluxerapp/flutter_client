import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/channel_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_item.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/guild_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/result_type.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_weights.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/user_candidate.dart';
import 'package:fluxer_app/shared/utils/unicode_confusables.dart';

List<String> _ids(List<DestinationSearchResult> results) => <String>[
  for (final DestinationSearchResult result in results) result.id,
];

void main() {
  group('searchDestinationUsers', () {
    const List<DestinationUserCandidate> users = <DestinationUserCandidate>[
      DestinationUserCandidate(id: '1', username: 'mallory'),
      DestinationUserCandidate(id: '2', username: 'xalice'),
      DestinationUserCandidate(
        id: '3',
        username: 'someone',
        globalName: 'Alice',
      ),
      DestinationUserCandidate(id: '4', username: 'a_l_i_c_e'),
    ];

    test('orders prefix, substring and fuzzy matches', () {
      final List<DestinationSearchResult> results = searchDestinationUsers(
        query: 'alice',
        users: users,
        weights: const <String, double>{},
        excludedIds: const <String>{},
        confusables: unicodeConfusables,
        limit: 10,
      );

      expect(_ids(results), <String>['3', '2', '4']);
      expect(results.first.matchedText, 'Alice');
      expect(results.first.score, 10 * kDestinationScoreScale);
    });

    test('weights friends above other people with the same match', () {
      final DestinationSearchWeights weights = buildDestinationSearchWeights(
        dmUserIds: const <String>[],
        frequent: const <DestinationFrequentItem>[],
        friendIds: const <String>['4'],
      );

      final List<DestinationSearchResult> results = searchDestinationUsers(
        query: 'a',
        users: const <DestinationUserCandidate>[
          DestinationUserCandidate(id: '3', username: 'ab'),
          DestinationUserCandidate(id: '4', username: 'ac'),
        ],
        weights: weights.users,
        excludedIds: const <String>{},
        confusables: unicodeConfusables,
        limit: 10,
      );

      expect(_ids(results), <String>['4', '3']);
    });

    test('skips excluded users', () {
      expect(
        searchDestinationUsers(
          query: 'mal',
          users: users,
          weights: const <String, double>{},
          excludedIds: const <String>{'1'},
          confusables: unicodeConfusables,
          limit: 10,
        ),
        isEmpty,
      );
    });
  });

  group('searchDestinationChannels', () {
    const List<DestinationChannelCandidate> channels =
        <DestinationChannelCandidate>[
          DestinationChannelCandidate(
            id: '10',
            name: 'general',
            isVoice: false,
            guildName: 'Fluxer',
          ),
          DestinationChannelCandidate(
            id: '11',
            name: 'General',
            isVoice: true,
            guildName: 'Fluxer',
          ),
          DestinationChannelCandidate(
            id: '12',
            name: 'general',
            isVoice: false,
            guildName: 'Other',
          ),
        ];

    test('uses community names to narrow multi word searches', () {
      expect(
        _ids(
          searchDestinationChannels(
            query: 'general fluxer',
            channels: channels,
            voiceOnly: false,
            weights: const <String, double>{},
            limit: 10,
          ),
        ),
        <String>['10', '11'],
      );
    });

    test('ranks voice channels below text channels in text search', () {
      final List<DestinationSearchResult> results = searchDestinationChannels(
        query: 'general',
        channels: channels,
        voiceOnly: false,
        weights: const <String, double>{},
        limit: 10,
      );

      expect(results.last.id, '11');
      expect(results.last.type, DestinationResultType.voiceChannel);
    });

    test('only returns voice channels in voice search', () {
      expect(
        _ids(
          searchDestinationChannels(
            query: 'gen',
            channels: channels,
            voiceOnly: true,
            weights: const <String, double>{},
            limit: 10,
          ),
        ),
        <String>['11'],
      );
    });

    test('matches a pasted channel id exactly', () {
      expect(
        _ids(
          searchDestinationChannels(
            query: '12',
            channels: channels,
            voiceOnly: false,
            weights: const <String, double>{},
            limit: 10,
            matchExactIds: true,
          ),
        ),
        <String>['12'],
      );
    });
  });

  test('searchDestinationGuilds skips the current community', () {
    expect(
      _ids(
        searchDestinationGuilds(
          query: 'flu',
          guilds: const <DestinationGuildCandidate>[
            DestinationGuildCandidate(id: 'g1', name: 'Fluxer'),
            DestinationGuildCandidate(id: 'g2', name: 'Fluxer HQ'),
          ],
          weights: const <String, double>{},
          excludedIds: const <String>{'g1'},
          limit: 5,
        ),
      ),
      <String>['g2'],
    );
  });
}
