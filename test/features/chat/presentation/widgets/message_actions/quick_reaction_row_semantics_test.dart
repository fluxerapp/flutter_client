import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/quick_reaction_row.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/test_l10n.dart';

void main() {
  testWidgets('quick reactions and the add button are named buttons', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final List<QuickReactionItem> reacted = <QuickReactionItem>[];
    int addTaps = 0;
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Scaffold(
            body: QuickReactionRow(
              onReaction: reacted.add,
              onAddMore: () => addTaps += 1,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final String thumbsUp = testL10n.pickerA11yReactWith('\u{1F44D}');
    expect(
      tester.getSemantics(find.bySemanticsLabel(thumbsUp)),
      matchesSemantics(label: thumbsUp, isButton: true, hasTapAction: true),
    );
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.chatMessageAddReaction),
      ),
      matchesSemantics(
        label: testL10n.chatMessageAddReaction,
        isButton: true,
        hasTapAction: true,
      ),
    );

    tester.semantics.tap(find.semantics.byLabel(thumbsUp));
    tester.semantics.tap(
      find.semantics.byLabel(testL10n.chatMessageAddReaction),
    );
    await tester.pump();

    expect(reacted, hasLength(1));
    expect(addTaps, 1);
    handle.dispose();
  });
}
