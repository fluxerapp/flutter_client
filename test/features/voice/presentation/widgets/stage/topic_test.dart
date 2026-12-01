import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  testWidgets('topic sheet insets its content on a phone', (
    WidgetTester tester,
  ) async {
    await openStageTestSheet(
      tester,
      (BuildContext context, WidgetRef ref) => showVoiceStageTopic(
        context,
        ref,
        channel: kStageTestChannel,
        mode: StageTopicMode.edit,
      ),
    );
    expect(tester.takeException(), isNull);
    expect(
      tester.getTopLeft(find.byType(EditableText)).dx,
      greaterThanOrEqualTo(16),
    );
    expect(
      tester.getTopLeft(find.text('Save topic')).dx,
      greaterThanOrEqualTo(16),
    );
  });
}
