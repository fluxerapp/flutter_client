import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/auth_viewport.dart';
import 'package:fluxer_app/features/ui/background/starfield_readable_content.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/pump_fluxer_app.dart';

void main() {
  testWidgets('keeps tall auth content scrollable above the keyboard', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(393, 852);
    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AuthViewport(
            maxWidth: 420,
            padding: EdgeInsets.all(20),
            child: SizedBox(height: 700),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    final ScrollableState scrollable = tester.state(find.byType(Scrollable));
    expect(scrollable.position.maxScrollExtent, greaterThan(0));
  });

  for (final bool overStarfield in [true, false]) {
    testWidgets(
      'stretches on overscroll only off the starfield ($overStarfield)',
      (tester) async {
        await tester.pumpWidget(
          pumpFluxerApp(
            child: Scaffold(
              body: AuthViewport(
                overStarfield: overStarfield,
                padding: EdgeInsets.zero,
                child: const SizedBox(height: 2000),
              ),
            ),
          ),
        );

        expect(
          find.byType(StretchingOverscrollIndicator),
          overStarfield ? findsNothing : findsOneWidget,
        );
        expect(
          find.byType(StarfieldReadableContent),
          overStarfield ? findsOneWidget : findsNothing,
        );
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );
  }
}
