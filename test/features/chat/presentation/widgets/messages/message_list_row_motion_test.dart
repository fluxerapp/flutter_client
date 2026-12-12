import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_row_motion.dart';
import 'package:fluxer_app/material_ui.dart';

void main() {
  testWidgets('MessageListLiveRemoval collapses', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MessageListLiveRemoval(child: SizedBox(height: 80, width: 200)),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(kMessageListLiveTailMotionDuration);
    await tester.pump();
    expect(find.byType(SizedBox), findsOneWidget);
  });

  testWidgets('MessageListLiveRemoval drops the row at once when motion off', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: MessageListLiveRemoval(
                child: SizedBox(height: 80, width: 200, child: Text('gone')),
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('gone'), findsNothing);
    expect(tester.getSize(find.byType(MessageListLiveRemoval)), Size.zero);
  });

  testWidgets('MessageListRowResize passes child through when motion off', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Scaffold(body: MessageListRowResize(child: Text('hello'))),
        ),
      ),
    );
    expect(find.text('hello'), findsOneWidget);
    expect(find.byType(AnimatedSize), findsNothing);
  });

  Future<ValueNotifier<(bool, double)>> pumpResize(WidgetTester tester) async {
    final ValueNotifier<(bool, double)> row = ValueNotifier<(bool, double)>((
      false,
      40,
    ));
    addTearDown(row.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Align(
          alignment: Alignment.topLeft,
          child: ValueListenableBuilder<(bool, double)>(
            valueListenable: row,
            builder: (_, (bool, double) value, _) => MessageListRowResize(
              enabled: value.$1,
              child: _Row(height: value.$2),
            ),
          ),
        ),
      ),
    );
    return row;
  }

  double height(WidgetTester tester) =>
      tester.getSize(find.byType(MessageListRowResize)).height;

  testWidgets('MessageListRowResize keeps the row when resizing toggles', (
    tester,
  ) async {
    final ValueNotifier<(bool, double)> row = await pumpResize(tester);
    final State<_Row> before = tester.state<State<_Row>>(find.byType(_Row));

    row.value = (true, 40);
    await tester.pump();
    expect(tester.state<State<_Row>>(find.byType(_Row)), same(before));

    row.value = (false, 40);
    await tester.pump();
    expect(tester.state<State<_Row>>(find.byType(_Row)), same(before));
  });

  testWidgets('MessageListRowResize animates height while resizing', (
    tester,
  ) async {
    final ValueNotifier<(bool, double)> row = await pumpResize(tester);

    row.value = (true, 40);
    await tester.pump();
    row.value = (true, 100);
    await tester.pump();
    await tester.pump(kMessageListLiveTailMotionDuration ~/ 4);
    expect(height(tester), allOf(greaterThan(40), lessThan(100)));

    await tester.pump(kMessageListLiveTailMotionDuration);
    expect(height(tester), 100);
  });

  testWidgets('MessageListRowResize tracks a row that keeps growing', (
    tester,
  ) async {
    final ValueNotifier<(bool, double)> row = await pumpResize(tester);
    row.value = (true, 40);
    await tester.pump();

    for (final double next in <double>[50, 60, 70, 80]) {
      row.value = (true, next);
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(height(tester), 80);
  });

  testWidgets(
    'MessageListRowResize finishes a resize after it is switched off',
    (tester) async {
      final ValueNotifier<(bool, double)> row = await pumpResize(tester);
      row.value = (true, 40);
      await tester.pump();
      row.value = (true, 100);
      await tester.pump();
      await tester.pump(kMessageListLiveTailMotionDuration ~/ 4);
      final double midway = height(tester);

      row.value = (false, 100);
      await tester.pump();
      expect(
        height(tester),
        allOf(greaterThanOrEqualTo(midway), lessThan(100)),
      );
      await tester.pump(kMessageListLiveTailMotionDuration);
      expect(height(tester), 100);
    },
  );

  testWidgets('MessageListRowResize follows the row at once otherwise', (
    tester,
  ) async {
    final ValueNotifier<(bool, double)> row = await pumpResize(tester);

    row.value = (false, 100);
    await tester.pump();
    expect(height(tester), 100);
    expect(tester.hasRunningAnimations, isFalse);
  });
}

class _Row extends StatefulWidget {
  const _Row({required this.height});

  final double height;

  @override
  State<_Row> createState() => _RowState();
}

class _RowState extends State<_Row> {
  @override
  Widget build(BuildContext context) =>
      SizedBox(width: 200, height: widget.height);
}
