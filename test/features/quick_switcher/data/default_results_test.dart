import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/data/default_input.dart';
import 'package:fluxer_app/features/quick_switcher/data/default_results.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_channel_visit.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';

import '../../../helpers/test_l10n.dart';
import '../quick_switcher_fixtures.dart';

void main() {
  group('generateQuickSwitcherDefaultResults', () {
    const List<Channel> channels = <Channel>[
      Channel(id: '10', guildId: 'g1', name: 'general', position: 1),
      Channel(id: '11', guildId: 'g1', name: 'news', position: 2),
      Channel(id: '12', guildId: 'g1', name: 'off-topic', position: 3),
      Channel(id: '13', guildId: 'g1', name: 'art', position: 4),
      Channel(id: '14', guildId: 'g1', name: 'music', position: 5),
      Channel(
        id: '20',
        guildId: 'g1',
        name: 'Lounge',
        type: ChannelType.guildVoice,
      ),
    ];

    test('shows up to seven previous channels under a header', () {
      final List<QuickSwitcherResult> results =
          generateQuickSwitcherDefaultResults(
            QuickSwitcherDefaultInput(
              resolver: testChannelResolver(
                guildChannels: channels,
                guilds: const <Guild>[testGuild],
              ),
              recentVisits: const <RecentChannelVisit>[
                RecentChannelVisit(channelId: '10', guildId: 'g1'),
                RecentChannelVisit(channelId: '20', guildId: 'g1'),
              ],
              unreadChannels: const <QuickSwitcherUnreadChannel>[],
            ),
          );

      expect(resultTitles(results), <String>[
        '# ${testL10n.quickSwitcherSectionPreviousChannels}',
        'general',
        'Lounge',
      ]);
      expect(results.last, isA<QuickSwitcherVoiceChannelResult>());
    });

    test('adds mention and unread sections and trims previous channels', () {
      final List<QuickSwitcherResult> results =
          generateQuickSwitcherDefaultResults(
            QuickSwitcherDefaultInput(
              resolver: testChannelResolver(
                guildChannels: channels,
                guilds: const <Guild>[testGuild],
                conversations: <DmConversation>[testDm('100', '200', 'Monty')],
              ),
              recentVisits: const <RecentChannelVisit>[
                RecentChannelVisit(channelId: '14', guildId: 'g1'),
                RecentChannelVisit(channelId: '10', guildId: 'g1'),
                RecentChannelVisit(channelId: '11', guildId: 'g1'),
                RecentChannelVisit(channelId: '12', guildId: 'g1'),
                RecentChannelVisit(channelId: '13', guildId: 'g1'),
              ],
              unreadChannels: const <QuickSwitcherUnreadChannel>[
                QuickSwitcherUnreadChannel(channelId: '100', mentionCount: 2),
                QuickSwitcherUnreadChannel(channelId: '13', guildId: 'g1'),
                QuickSwitcherUnreadChannel(channelId: '12', guildId: 'g1'),
                QuickSwitcherUnreadChannel(channelId: '10', guildId: 'g1'),
                QuickSwitcherUnreadChannel(channelId: '20', guildId: 'g1'),
              ],
              currentChannelId: '14',
              currentGuildId: 'g1',
            ),
          );

      expect(resultTitles(results), <String>[
        '# ${testL10n.quickSwitcherSectionPreviousChannels}',
        'general',
        'news',
        'off-topic',
        '# ${testL10n.quickSwitcherMentionsLabel}',
        'Monty',
        '# ${testL10n.quickSwitcherSectionUnreadChannels}',
        'art',
      ]);
    });

    test('skips unread channels of other communities', () {
      final List<QuickSwitcherResult> results =
          generateQuickSwitcherDefaultResults(
            QuickSwitcherDefaultInput(
              resolver: testChannelResolver(
                guildChannels: channels,
                guilds: const <Guild>[testGuild],
              ),
              recentVisits: const <RecentChannelVisit>[],
              unreadChannels: const <QuickSwitcherUnreadChannel>[
                QuickSwitcherUnreadChannel(channelId: '11', guildId: 'g1'),
              ],
              currentGuildId: 'g2',
            ),
          );

      expect(results, isEmpty);
    });
  });
}
