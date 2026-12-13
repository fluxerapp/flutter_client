import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/test_l10n.dart';
import 'premium_store_test_app.dart';

Future<void> _pump(WidgetTester tester, {bool official = true}) async {
  tester.view
    ..physicalSize = const Size(1280, 900)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final ScrollController controller = ScrollController();
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    premiumStoreTestApp(
      brightness: Brightness.dark,
      controller: controller,
      overrides: [isActiveInstanceOfficialProvider.overrideWithValue(official)],
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('desktop lists the Operator Pass and donating', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    await _pump(tester);
    expect(
      find.text(
        testL10n.premiumPageSupportTitle(InstanceConstants.defaultProductName),
      ),
      findsOneWidget,
    );
    expect(find.text(testL10n.operatorPassName), findsOneWidget);
    expect(find.text(testL10n.premiumPageDonateTitle), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('another instance on desktop leaves them out', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    await _pump(tester, official: false);
    expect(find.text(testL10n.operatorPassName), findsNothing);
    expect(find.text(testL10n.premiumPageDonateTitle), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('iOS leaves out the other ways to support', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await _pump(tester);
    expect(
      find.text(
        testL10n.premiumPageSupportTitle(InstanceConstants.defaultProductName),
      ),
      findsNothing,
    );
    expect(find.text(testL10n.premiumPageDonateTitle), findsNothing);
    expect(
      find.text(
        testL10n.premiumPageAddsTitle(
          InstanceConstants.defaultPremiumProductName,
        ),
      ),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });
}
