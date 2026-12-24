import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_empty_state.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/input_modality_override.dart';
import '../../../../helpers/pump_fluxer_app.dart';

const Key _kContentKey = Key('content');

Future<void> _pump(
  WidgetTester tester, {
  required bool touch,
  required double contentHeight,
}) => tester.pumpWidget(
  pumpFluxerApp(
    overrides: [inputModalityOverride(touch: touch)],
    child: MediaQuery(
      data: const MediaQueryData(size: Size(800, 600)),
      child: VoiceJoinEmptyState(
        childBuilder: (VoiceJoinEmptyLayout layout) => <Widget>[
          SizedBox(key: _kContentKey, width: 100, height: contentHeight),
        ],
      ),
    ),
  ),
);

void main() {
  for (final bool touch in <bool>[true, false]) {
    testWidgets('content stays centered while it fits (touch: $touch)', (
      WidgetTester tester,
    ) async {
      await _pump(tester, touch: touch, contentHeight: 100);
      expect(
        tester.getCenter(find.byKey(_kContentKey)),
        tester.getCenter(find.byType(VoiceJoinEmptyState)),
      );
    });

    testWidgets('content scrolls when it does not fit (touch: $touch)', (
      WidgetTester tester,
    ) async {
      await _pump(tester, touch: touch, contentHeight: 900);
      expect(tester.takeException(), isNull);
      final double before = tester.getTopLeft(find.byKey(_kContentKey)).dy;
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -200),
      );
      await tester.pump();
      expect(tester.getTopLeft(find.byKey(_kContentKey)).dy, lessThan(before));
    });
  }
}
