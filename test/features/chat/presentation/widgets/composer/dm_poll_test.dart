import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/composer_channel_textarea_harness.dart';
import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

Override _polls({required bool enabled}) =>
    experimentsProvider.overrideWithValue(
      ExperimentAssignmentsResponseAssignments(
        polls: PollsAssignmentResponse(
          enabled: enabled,
          experimentEnabled: true,
        ),
      ),
    );

void main() {
  for (final bool enabled in <bool>[true, false]) {
    testWidgets('a direct message offers polls when they are on: $enabled', (
      WidgetTester tester,
    ) async {
      await pumpComposerChannelTextareaHarness(
        tester,
        extraOverrides: <Override>[
          inputModalityOverride(touch: true),
          _polls(enabled: enabled),
        ],
      );
      await tester.tap(
        find.byKey(const ValueKey<String>('mobile-composer-attach')),
      );
      await tester.pumpAndSettle();

      expect(
        find.text(testL10n.composerPlusCreatePoll),
        enabled ? findsOneWidget : findsNothing,
      );
      if (enabled) {
        await tester.tap(find.text(testL10n.composerPlusCreatePoll));
        await tester.pumpAndSettle();
        expect(find.text(testL10n.pollCreateQuestionLabel), findsOneWidget);
        expect(find.text(testL10n.pollCreateVotesAnonymous), findsNothing);
        expect(find.text(testL10n.pollPrivacyPublic), findsOneWidget);
      }
      await releaseTestWidgetTree(tester);
    });
  }
}
