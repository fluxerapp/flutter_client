import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/banner.dart';
import 'package:fluxer_app/material_ui.dart';

import 'premium_store_test_app.dart';

Future<void> _pumpStore(
  WidgetTester tester,
  ScrollController controller, {
  Size size = const Size(1280, 900),
}) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    premiumStoreTestApp(brightness: Brightness.dark, controller: controller),
  );
}

bool _bannerShown(WidgetTester tester) {
  return tester
      .widget<PremiumStoreBanner>(find.byType(PremiumStoreBanner))
      .shown;
}

void main() {
  testWidgets('store panels skip the backdrop blur on scroll', (
    WidgetTester tester,
  ) async {
    final ScrollController controller = ScrollController();
    addTearDown(controller.dispose);
    await _pumpStore(tester, controller);
    await tester.pump();

    expect(find.byType(BackdropFilter), findsNothing);
  });

  testWidgets('the banner shows once the hero scrolls away', (
    WidgetTester tester,
  ) async {
    final ScrollController controller = ScrollController();
    addTearDown(controller.dispose);
    await _pumpStore(tester, controller);
    await tester.pump();
    expect(_bannerShown(tester), isFalse);

    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pump();
    expect(_bannerShown(tester), isTrue);

    controller.jumpTo(0);
    await tester.pump();
    expect(_bannerShown(tester), isFalse);
  });

  testWidgets('phones never show the banner', (WidgetTester tester) async {
    final ScrollController controller = ScrollController();
    addTearDown(controller.dispose);
    await _pumpStore(tester, controller, size: const Size(412, 915));
    await tester.pump();
    expect(find.byType(PremiumStoreBanner), findsNothing);

    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pump();
    expect(find.byType(PremiumStoreBanner), findsNothing);
  });
}
