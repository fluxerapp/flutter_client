import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/role_controls.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/stage_widget_test_harness.dart';

Future<void> _pump(
  WidgetTester tester, {
  required StageRole role,
  bool manageSpeakers = false,
}) async {
  useStageTestView(tester, const Size(400, 200));
  await pumpStageTestWidget(
    tester,
    role: role,
    touch: false,
    manageSpeakers: manageSpeakers,
    child: const Center(
      child: VoiceStageRoleControls(stage: (guildId: 'g1', channelId: 'c1')),
    ),
  );
}

void main() {
  testWidgets('speakers can leave the stage', (WidgetTester tester) async {
    await _pump(tester, role: StageRole.speaker);
    expect(find.bySemanticsLabel('Leave the stage'), findsOneWidget);
  });

  testWidgets('invited listeners can go on stage', (WidgetTester tester) async {
    await _pump(tester, role: StageRole.invited);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Go on stage')),
      isSemantics(isButton: true, isToggled: true),
    );
  });

  testWidgets('requesting listeners can lower the hand', (
    WidgetTester tester,
  ) async {
    await _pump(tester, role: StageRole.requesting);
    expect(find.bySemanticsLabel('Lower hand'), findsOneWidget);
  });

  testWidgets('speaker managers can go on stage directly', (
    WidgetTester tester,
  ) async {
    await _pump(tester, role: StageRole.audience, manageSpeakers: true);
    expect(find.bySemanticsLabel('Go on stage'), findsOneWidget);
  });

  testWidgets('listeners raise a hand', (WidgetTester tester) async {
    await _pump(tester, role: StageRole.audience);
    expect(find.bySemanticsLabel('Raise hand'), findsOneWidget);
  });
}
