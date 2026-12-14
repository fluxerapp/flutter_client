import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/utils/selection.dart';

const List<QuickSwitcherResult> _results = <QuickSwitcherResult>[
  QuickSwitcherHeaderResult(title: 'Recent'),
  QuickSwitcherTextChannelResult(title: 'a', channelId: '1', guildId: 'g'),
  QuickSwitcherHeaderResult(title: 'Unread'),
  QuickSwitcherTextChannelResult(title: 'b', channelId: '2', guildId: 'g'),
];

void main() {
  test('moving the selection skips headers and wraps around', () {
    expect(movedQuickSwitcherSelection(_results, 1, 1), 3);
    expect(movedQuickSwitcherSelection(_results, 3, 1), 1);
    expect(movedQuickSwitcherSelection(_results, 1, -1), 3);
    expect(movedQuickSwitcherSelection(_results, -1, 1), 1);
    expect(movedQuickSwitcherSelection(_results, -1, -1), 3);
    expect(
      movedQuickSwitcherSelection(const <QuickSwitcherResult>[], 0, 1),
      isNull,
    );
  });

  test(
    'a recomputed list keeps the selected result when it is still there',
    () {
      const List<QuickSwitcherResult> next = <QuickSwitcherResult>[
        QuickSwitcherTextChannelResult(
          title: 'b',
          channelId: '2',
          guildId: 'g',
        ),
        QuickSwitcherTextChannelResult(
          title: 'a',
          channelId: '1',
          guildId: 'g',
        ),
      ];

      expect(
        recomputedQuickSwitcherSelection(
          previousResults: _results,
          previousIndex: 3,
          results: next,
          resetSelection: false,
        ),
        0,
      );
      expect(
        recomputedQuickSwitcherSelection(
          previousResults: _results,
          previousIndex: 3,
          results: _results,
          resetSelection: true,
        ),
        1,
      );
    },
  );
}
