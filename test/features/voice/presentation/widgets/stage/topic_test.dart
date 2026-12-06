import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/checkbox/fluxer_checkbox.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/frame.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/sheet.dart';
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
    expect(tester.getTopLeft(find.text('Save')).dx, greaterThanOrEqualTo(16));
  });

  for (final Size size in <Size>[const Size(375, 812), const Size(1024, 768)]) {
    testWidgets('going live on touch uses a bottom sheet at $size', (
      WidgetTester tester,
    ) async {
      useStageTestView(tester, size);
      await pumpStageTestWidget(
        tester,
        role: StageRole.audience,
        child: Consumer(
          builder: (BuildContext context, WidgetRef ref, Widget? _) =>
              TextButton(
                onPressed: () => showVoiceStageTopic(
                  context,
                  ref,
                  channel: kStageTestChannel,
                  mode: StageTopicMode.start,
                ),
                child: const Text('open'),
              ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(VoiceStageDialogSheet), findsOneWidget);
      expect(find.byType(VoiceStageDialogFrame), findsNothing);
      expect(find.byType(FluxerBottomSheetDragHandle), findsOneWidget);
      expect(find.byType(FluxerCheckbox), findsOneWidget);
      expect(
        tester.getBottomLeft(find.byType(VoiceStageDialogSheet)).dy,
        greaterThan(size.height * 0.6),
      );
    });
  }
}
