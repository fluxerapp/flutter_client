import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/header.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../../../helpers/stage_widget_test_harness.dart';

Future<void> _pumpHeader(WidgetTester tester, double width) async {
  useStageTestView(tester, Size(width, 80));
  await pumpStageTestWidget(
    tester,
    role: StageRole.speaker,
    touch: false,
    child: const Align(
      alignment: Alignment.topCenter,
      child: VoiceStageHeader(channel: kStageTestChannel, mobile: false),
    ),
  );
}

void main() {
  testWidgets('wide header shows the channel name, topic and counts', (
    WidgetTester tester,
  ) async {
    await _pumpHeader(tester, 900);
    expect(tester.takeException(), isNull);
    expect(find.text('town-hall'), findsOneWidget);
    expect(find.text(kStageTestTopic), findsOneWidget);
    expect(find.text('3 on stage'), findsOneWidget);
  });

  testWidgets('medium header drops the counts', (WidgetTester tester) async {
    await _pumpHeader(tester, 560);
    expect(tester.takeException(), isNull);
    expect(find.text(kStageTestTopic), findsOneWidget);
    expect(find.text('3 on stage'), findsNothing);
  });

  testWidgets('narrow header drops the topic', (WidgetTester tester) async {
    await _pumpHeader(tester, 360);
    expect(tester.takeException(), isNull);
    expect(find.text('town-hall'), findsOneWidget);
    expect(find.text(kStageTestTopic), findsNothing);
  });

  testWidgets('mobile header shows the chat button when chat opens', (
    WidgetTester tester,
  ) async {
    int opened = 0;
    useStageTestView(tester, const Size(375, 120));
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      child: Align(
        alignment: Alignment.topCenter,
        child: VoiceStageHeader(
          channel: kStageTestChannel,
          mobile: true,
          onOpenChat: () => opened++,
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byIcon(PhosphorIconsFill.chatCircle));
    expect(opened, 1);
  });

  testWidgets('mobile header hides the chat button without chat', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(375, 120));
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      child: const Align(
        alignment: Alignment.topCenter,
        child: VoiceStageHeader(channel: kStageTestChannel, mobile: true),
      ),
    );
    expect(find.byIcon(PhosphorIconsFill.chatCircle), findsNothing);
  });
}
