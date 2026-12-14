import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/data/general_results.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/nav_l10n.dart';

import '../../../helpers/test_l10n.dart';
import '../quick_switcher_fixtures.dart';

void main() {
  group('generateQuickSwitcherGeneralResults', () {
    test('returns one ranked list without section headers', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: const <Channel>[
          Channel(id: '10', guildId: 'g1', name: 'general-chat'),
          Channel(id: '11', guildId: 'g1', name: 'general'),
        ],
        guilds: const <Guild>[
          testGuild,
          Guild(id: 'g3', name: 'Generalists'),
        ],
      );

      final List<QuickSwitcherResult> results =
          generateQuickSwitcherGeneralResults(
            search: 'general',
            context: testSearchContext(sets),
            l10n: testL10n,
          );

      expect(results.whereType<QuickSwitcherHeaderResult>(), isEmpty);
      expect(resultTitles(results), <String>[
        'general',
        'general-chat',
        'Generalists',
      ]);
    });

    test('ranks frequently used channels above equally matching ones', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: const <Channel>[
          Channel(id: '10', guildId: 'g1', name: 'dev-alpha'),
          Channel(id: '11', guildId: 'g1', name: 'dev-beta'),
        ],
        guilds: const <Guild>[testGuild],
      );

      final List<QuickSwitcherResult> results =
          generateQuickSwitcherGeneralResults(
            search: 'dev',
            context: testSearchContext(
              sets,
              frecency: testFrecency(<String>['11']),
            ),
            l10n: testL10n,
          );

      expect(resultTitles(results), <String>['dev-beta', 'dev-alpha']);
    });

    test('matches people ignoring accents and confusable letters', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        conversations: <DmConversation>[testDm('100', '200', 'José')],
      );

      final List<QuickSwitcherResult> results =
          generateQuickSwitcherGeneralResults(
            search: 'jose',
            context: testSearchContext(sets),
            l10n: testL10n,
          );

      expect(results.single, isA<QuickSwitcherUserResult>());
    });

    test('expands to the mode limit when only one category matches', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: <Channel>[
          for (int i = 0; i < 8; i++)
            Channel(id: '${10 + i}', guildId: 'g1', name: 'topic-$i'),
        ],
        guilds: const <Guild>[testGuild],
      );

      expect(
        generateQuickSwitcherGeneralResults(
          search: 'topic',
          context: testSearchContext(sets),
          l10n: testL10n,
        ),
        hasLength(8),
      );
    });

    test('keeps each category at five rows when several match', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: <Channel>[
          for (int i = 0; i < 8; i++)
            Channel(id: '${10 + i}', guildId: 'g1', name: 'topic-$i'),
        ],
        guilds: const <Guild>[
          testGuild,
          Guild(id: 'g3', name: 'Topics'),
        ],
      );

      final List<QuickSwitcherResult> results =
          generateQuickSwitcherGeneralResults(
            search: 'topic',
            context: testSearchContext(sets),
            l10n: testL10n,
          );

      expect(results.whereType<QuickSwitcherTextChannelResult>(), hasLength(5));
      expect(results.whereType<QuickSwitcherGuildResult>(), hasLength(1));
    });

    test('lists threads and forum posts with their parent channel', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        channels: const <Channel>[
          Channel(id: '10', guildId: 'g1', name: 'launch-chat'),
          Channel(
            id: '11',
            guildId: 'g1',
            name: 'launch-forum',
            type: ChannelType.guildForum,
          ),
          Channel(
            id: '12',
            guildId: 'g1',
            name: 'Launch checklist',
            type: ChannelType.publicThread,
            parentId: '10',
          ),
          Channel(
            id: '13',
            guildId: 'g1',
            name: 'Launch post',
            type: ChannelType.publicThread,
            parentId: '11',
          ),
        ],
        guilds: const <Guild>[Guild(id: 'g1', name: 'Test Guild')],
      );

      final Map<String, QuickSwitcherTextChannelResult> byId =
          <String, QuickSwitcherTextChannelResult>{
            for (final QuickSwitcherResult result
                in generateQuickSwitcherGeneralResults(
                  search: 'launch',
                  context: testSearchContext(sets),
                  l10n: testL10n,
                ))
              if (result is QuickSwitcherTextChannelResult)
                result.channelId: result,
          };

      expect(byId.keys, containsAll(<String>['10', '11', '12', '13']));
      expect(byId['11']!.channelType, ChannelType.guildForum);
      expect(byId['12']!.subtitle, 'launch-chat · Test Guild');
      expect(byId['13']!.subtitle, 'launch-forum · Test Guild');
    });

    test('finds settings tabs and their sections', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        settingsSections: const <UserSettingsSection>{
          UserSettingsSection.lookAndFeel,
          UserSettingsSection.accessibility,
        },
      );
      final String tab = userSettingsSectionLabel(
        testL10n,
        UserSettingsSection.accessibility,
      );

      final List<QuickSwitcherSettingsResult> results =
          generateQuickSwitcherGeneralResults(
            search: tab,
            context: testSearchContext(sets),
            l10n: testL10n,
          ).whereType<QuickSwitcherSettingsResult>().toList();

      expect(results.first.title, tab);
      expect(results.first.section, UserSettingsSection.accessibility);
      expect(results.first.fieldId, isNull);
      expect(
        sets.settings.where(
          (QuickSwitcherSettingsCandidate candidate) =>
              candidate.section == UserSettingsSection.lookAndFeel &&
              candidate.fieldId == 'theme',
        ),
        hasLength(1),
      );
    });
  });
}
