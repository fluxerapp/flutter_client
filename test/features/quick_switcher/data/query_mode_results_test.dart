import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/data/query_mode_results.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/query_mode.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';

import '../../../helpers/test_l10n.dart';
import '../quick_switcher_fixtures.dart';

void main() {
  group('generateQuickSwitcherQueryModeResults', () {
    test('lists the current community channels when # has no search', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: const <Channel>[
          Channel(id: '10', guildId: 'g1', name: 'alpha', position: 1),
          Channel(id: '11', guildId: 'g1', name: 'beta', position: 2),
          Channel(
            id: '12',
            guildId: 'g1',
            name: 'Lounge',
            type: ChannelType.guildVoice,
          ),
          Channel(id: '20', guildId: 'g2', name: 'elsewhere'),
        ],
        guilds: const <Guild>[testGuild, testOtherGuild],
      );

      final List<QuickSwitcherResult> results =
          generateQuickSwitcherQueryModeResults(
            queryMode: QuickSwitcherQueryMode.textChannel,
            search: '',
            context: testSearchContext(
              sets,
              frecency: testFrecency(<String>['11']),
              currentGuildId: 'g1',
            ),
            l10n: testL10n,
          );

      expect(resultTitles(results), <String>[
        '# ${testL10n.quickSwitcherSearchingTextChannels}',
        'beta',
        'alpha',
      ]);
    });

    test('lists voice channels when ! has no search', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: const <Channel>[
          Channel(id: '10', guildId: 'g1', name: 'alpha'),
          Channel(
            id: '12',
            guildId: 'g1',
            name: 'Lounge',
            type: ChannelType.guildVoice,
          ),
        ],
        guilds: const <Guild>[testGuild],
      );

      expect(
        resultTitles(
          generateQuickSwitcherQueryModeResults(
            queryMode: QuickSwitcherQueryMode.voiceChannel,
            search: '',
            context: testSearchContext(sets, currentGuildId: 'g1'),
            l10n: testL10n,
          ),
        ),
        <String>['# ${testL10n.quickSwitcherSearchingVoiceChannels}', 'Lounge'],
      );
    });

    test('lists recent authors when @ has no search', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets();

      final List<QuickSwitcherResult> results =
          generateQuickSwitcherQueryModeResults(
            queryMode: QuickSwitcherQueryMode.user,
            search: '',
            context: testSearchContext(sets),
            l10n: testL10n,
            recentAuthors: const <QuickSwitcherUserCandidate>[
              QuickSwitcherUserCandidate(id: '7', title: 'Ada', userId: '7'),
            ],
          );

      expect(resultTitles(results), <String>[
        '# ${testL10n.quickSwitcherSearchingAllUsers}',
        'Ada',
      ]);
    });

    test('searches text channels under the searching header', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: const <Channel>[
          Channel(id: '10', guildId: 'g1', name: 'general'),
          Channel(id: '11', guildId: 'g1', name: 'random'),
        ],
        guilds: const <Guild>[testGuild],
      );

      expect(
        resultTitles(
          generateQuickSwitcherQueryModeResults(
            queryMode: QuickSwitcherQueryMode.textChannel,
            search: 'gen',
            context: testSearchContext(sets),
            l10n: testL10n,
          ),
        ),
        <String>['# ${testL10n.quickSwitcherSearchingTextChannels}', 'general'],
      );
    });

    test('lists communities and shortcuts when * has no search', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        guilds: const <Guild>[testGuild],
      );

      expect(
        resultTitles(
          generateQuickSwitcherQueryModeResults(
            queryMode: QuickSwitcherQueryMode.guild,
            search: '',
            context: testSearchContext(sets),
            l10n: testL10n,
          ),
        ),
        <String>[
          '# ${testL10n.quickSwitcherSearchingCommunities}',
          'Guild',
          testL10n.quickSwitcherHomeLabel,
        ],
      );
    });
  });
}
