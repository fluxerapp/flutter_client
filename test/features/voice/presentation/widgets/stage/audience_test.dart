import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/audience.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  testWidgets('audience sheet insets its content on a phone', (
    WidgetTester tester,
  ) async {
    await openStageTestSheet(
      tester,
      (BuildContext context, WidgetRef ref) =>
          showVoiceStageAudience(context, guildId: 'g1', channelId: 'c1'),
    );
    expect(tester.takeException(), isNull);
    expect(
      tester.getTopLeft(find.text('1,234 listening')).dx,
      greaterThanOrEqualTo(16),
    );
  });
}
