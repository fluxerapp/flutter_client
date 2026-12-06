import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/popout/fluxer_hover_popout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Widget _app(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    localizationsDelegates: FluxerLocalizations.localizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  testWidgets('show details action sits on the labelled child node', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Text('Sibling'),
            FluxerHoverPopout(
              targetAnchor: Alignment.bottomCenter,
              followerAnchor: Alignment.topCenter,
              popoutBuilder: (BuildContext _, VoidCallback _) =>
                  const Text('Details card'),
              child: Semantics(
                container: true,
                button: true,
                label: 'Stream row',
                onTap: () {},
                child: const SizedBox(width: 80, height: 24),
              ),
            ),
          ],
        ),
      ),
    );

    final SemanticsNode node = tester.getSemantics(
      find.bySemanticsLabel('Stream row'),
    );
    final SemanticsData data = node.getSemanticsData();
    expect(data.label, 'Stream row');
    expect(data.customSemanticsActionIds, hasLength(1));
    final CustomSemanticsAction action = CustomSemanticsAction.getAction(
      data.customSemanticsActionIds!.single,
    )!;
    expect(action.label, 'Show details');
    expect(find.text('Details card'), findsNothing);

    node.owner!.performAction(
      node.id,
      SemanticsAction.customAction,
      data.customSemanticsActionIds!.single,
    );
    await tester.pumpAndSettle();
    expect(find.text('Details card'), findsOneWidget);

    final SemanticsNode sibling = tester.getSemantics(
      find.bySemanticsLabel('Sibling'),
    );
    expect(sibling.getSemanticsData().customSemanticsActionIds, isEmpty);
    handle.dispose();
  });
}
