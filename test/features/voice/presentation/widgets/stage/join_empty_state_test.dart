import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/join_empty_state.dart';

import '../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  testWidgets('stage join view wraps a long topic on a phone', (
    WidgetTester tester,
  ) async {
    useStageTestPhoneView(tester);
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      child: const VoiceStageJoinEmptyState(
        guildId: 'g1',
        channel: kStageTestChannel,
      ),
    );
    expect(tester.takeException(), isNull);
    final RenderParagraph title = tester.renderObject<RenderParagraph>(
      find.text(kStageTestTopic),
    );
    expect(title.maxLines, greaterThan(1));
  });
}
