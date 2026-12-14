import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/scaffold.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/test_l10n.dart';
import 'premium_store_test_app.dart';

Color _textColor(WidgetTester tester, String text) {
  return tester
      .renderObject<RenderParagraph>(find.text(text).first)
      .text
      .style!
      .color!;
}

Color _pageColor(WidgetTester tester) {
  return tester
      .widget<ColoredBox>(
        find
            .descendant(
              of: find.byType(PremiumStoreScaffold),
              matching: find.byType(ColoredBox),
            )
            .first,
      )
      .color;
}

Future<void> _pump(WidgetTester tester, Brightness brightness) async {
  tester.view
    ..physicalSize = const Size(412, 915)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final ScrollController controller = ScrollController();
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    premiumStoreTestApp(brightness: brightness, controller: controller),
  );
  await tester.pump();
}

void main() {
  testWidgets('light theme follows the app surfaces', (
    WidgetTester tester,
  ) async {
    await _pump(tester, Brightness.light);
    final colors = buildLightColorTheme();

    expect(_pageColor(tester), colors.backgroundPrimary);
    expect(
      _textColor(
        tester,
        testL10n.premiumPageAddsTitle(
          InstanceConstants.defaultPremiumProductName,
        ),
      ),
      colors.textPrimary,
    );
    expect(
      _textColor(
        tester,
        '${InstanceConstants.defaultProductName} ${InstanceConstants.defaultPremiumProductName}',
      ),
      PremiumPagePalette.standard.indigo0,
    );
  });

  testWidgets('dark theme follows the app surfaces', (
    WidgetTester tester,
  ) async {
    await _pump(tester, Brightness.dark);
    final colors = buildDarkColorTheme();

    expect(_pageColor(tester), colors.backgroundPrimary);
    expect(
      _textColor(
        tester,
        testL10n.premiumPageAddsTitle(
          InstanceConstants.defaultPremiumProductName,
        ),
      ),
      colors.textPrimary,
    );
  });
}
