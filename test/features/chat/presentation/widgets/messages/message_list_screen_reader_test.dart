import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';

import 'message_list_test_harness.dart';

class _ScreenReader extends ScreenReaderActive {
  _ScreenReader(this.active);

  final bool active;

  @override
  bool build() => active;
}

final RegExp _windowRow = RegExp(r'window message (\d+)(?=,|$)');

List<int> _windowRowOrder(WidgetTester tester) => <int>[
  for (final SemanticsNode node
      in tester.semantics.simulatedAccessibilityTraversal())
    for (final RegExpMatch match in _windowRow.allMatches(
      node.getSemanticsData().label,
    ))
      int.parse(match.group(1)!),
];

Future<AroundAckMessageListHarness> _pump(
  WidgetTester tester, {
  required int messageCount,
  required bool screenReader,
}) async {
  configureMessageListViewport(tester);
  final AroundAckMessageListHarness harness =
      await createBottomMessageListHarness(messageCount: messageCount);
  await tester.pumpWidget(
    messageListApp(
      database: harness.database,
      chatViewModel: harness.chatViewModel,
      overrides: [
        screenReaderActiveProvider.overrideWith(
          () => _ScreenReader(screenReader),
        ),
      ],
    ),
  );
  await tester.pumpAndSettle();
  return harness;
}

void main() {
  testWidgets('screen readers move through messages one stop each, oldest '
      'to newest', (WidgetTester tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await _pump(tester, messageCount: 12, screenReader: true);

    final List<int> order = _windowRowOrder(tester);
    expect(order.length, greaterThan(2));
    expect(order.toSet().length, order.length);
    expect(order, List<int>.of(order)..sort());
    handle.dispose();
    await disposeMessageList(tester);
  });

  for (final bool screenReader in <bool>[true, false]) {
    testWidgets('new messages at the bottom '
        '${screenReader ? 'keep' : 'may remount'} the list '
        '(screen reader ${screenReader ? 'on' : 'off'})', (
      WidgetTester tester,
    ) async {
      final AroundAckMessageListHarness harness = await _pump(
        tester,
        messageCount: 40,
        screenReader: screenReader,
      );
      final int epoch = messageListAnchorEpoch(tester);

      injectLiveCreates(harness.chatViewModel, harness.messages, count: 80);
      await tester.pumpAndSettle();
      await pumpMessageListIdleTrim(tester);

      if (screenReader) {
        expect(messageListAnchorEpoch(tester), epoch);
      } else {
        expect(messageListAnchorEpoch(tester), isNot(epoch));
      }
      expect(find.byType(MessageList), findsOneWidget);
      await disposeMessageList(tester);
    });
  }

  testWidgets('loading older messages keeps the list mounted for a screen '
      'reader', (WidgetTester tester) async {
    final AroundAckMessageListHarness harness = await _pump(
      tester,
      messageCount: 40,
      screenReader: true,
    );
    final int epoch = messageListAnchorEpoch(tester);

    harness.prependOlderMessages(count: 40);
    await tester.pumpAndSettle();

    expect(messageListAnchorEpoch(tester), epoch);
    await disposeMessageList(tester);
  });
}
