import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/data/account_results.dart';
import 'package:fluxer_app/features/quick_switcher/data/other_account_results.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/other_account_index.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';

import '../../../helpers/account_entries_override.dart';
import '../../../helpers/test_l10n.dart';
import '../quick_switcher_fixtures.dart';

void main() {
  final QuickSwitcherCandidateSets sets = testCandidateSets(
    channels: <Channel>[
      const Channel(id: '10', guildId: 'g1', name: 'general'),
      for (int i = 0; i < 9; i++)
        Channel(id: '2$i', guildId: 'g1', name: 'generic-$i'),
    ],
    guilds: const <Guild>[testGuild],
  );
  final List<QuickSwitcherOtherAccountIndex> accounts =
      <QuickSwitcherOtherAccountIndex>[
        QuickSwitcherOtherAccountIndex(
          account: testAccountEntry('ben', name: 'Ben').account,
          sets: sets,
          sources: testSearchContext(sets).sources,
        ),
      ];

  List<QuickSwitcherResult> search(String query) =>
      generateOtherAccountDestinationResults(
        search: query,
        accounts: accounts,
        l10n: testL10n,
      );

  test('opens the channel on its own account', () {
    final QuickSwitcherAccountDestinationResult result =
        search('general').first as QuickSwitcherAccountDestinationResult;
    expect(result.title, 'general');
    expect(result.subtitle, 'Guild · Ben');
    expect(result.path, '/channels/g1/10');
    expect(result.account.userId, 'ben');
  });

  test('finds communities', () {
    final QuickSwitcherAccountDestinationResult result = search('Guild')
        .whereType<QuickSwitcherAccountDestinationResult>()
        .firstWhere((result) => result.channelType == null);
    expect(result.path, '/channels/g1');
    expect(result.subtitle, 'Ben');
  });

  test('shows a few rows per account and none without a query', () {
    expect(search('gener'), hasLength(5));
    expect(search(' '), isEmpty);
  });

  test('destinations follow the matching accounts under one header', () {
    final List<QuickSwitcherResult> results =
        generateQuickSwitcherAccountResults(
          search: 'general',
          accounts: [accounts.single.account],
          loaded: accounts,
          l10n: testL10n,
        );
    expect(
      (results.first as QuickSwitcherHeaderResult).title,
      testL10n.quickSwitcherSectionOtherAccounts,
    );
    expect(results[1], isA<QuickSwitcherAccountDestinationResult>());
  });
}
