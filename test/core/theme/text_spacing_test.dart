import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/pump_fluxer_app.dart';

void main() {
  for (final String language in <String>['en', 'ja', 'th']) {
    testWidgets('text adds no letter spacing of its own in $language', (
      tester,
    ) async {
      await tester.pumpWidget(
        pumpFluxerApp(
          locale: Locale(language),
          child: Scaffold(
            body: Builder(
              builder: (BuildContext context) => Column(
                children: <Widget>[
                  Text('plain', style: context.textStyles.bodySmall),
                  FilledButton(onPressed: () {}, child: const Text('button')),
                ],
              ),
            ),
          ),
        ),
      );

      for (final String text in <String>['plain', 'button']) {
        final RenderParagraph rendered = tester.renderObject(find.text(text));
        expect(rendered.text.style?.letterSpacing ?? 0, 0, reason: text);
      }
    });
  }
}
