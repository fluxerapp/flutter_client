import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/utils/announcements.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_semantics.dart';

import '../../../helpers/test_l10n.dart';

final List<QuickSwitcherResult> _results = <QuickSwitcherResult>[
  QuickSwitcherHeaderResult(
    title: testL10n.quickSwitcherSectionPreviousChannels,
  ),
  const QuickSwitcherTextChannelResult(
    title: 'general',
    channelId: '10',
    guildId: 'g1',
    subtitle: 'Guild',
  ),
  const QuickSwitcherTextChannelResult(
    title: 'news',
    channelId: '11',
    guildId: 'g1',
    subtitle: 'Guild',
  ),
  QuickSwitcherHeaderResult(title: testL10n.quickSwitcherSectionUnreadChannels),
  const QuickSwitcherTextChannelResult(
    title: 'art',
    channelId: '12',
    guildId: 'g1',
    subtitle: 'Guild',
  ),
];

void main() {
  test('selection announcements include the position in the list', () {
    final QuickSwitcherState state = QuickSwitcherState(
      isOpen: true,
      query: 'ar',
      results: _results,
      selectedIndex: 4,
    );

    expect(
      quickSwitcherSelectionAnnouncement(testL10n, state),
      testL10n.quickSwitcherSuggestionForQuery(
        'ar',
        quickSwitcherResultSemanticLabel(testL10n, _results[4]),
        3,
        3,
      ),
    );
  });
}
