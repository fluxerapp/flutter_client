import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/guild_sidebar/line_reveal.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/pump_fluxer_app.dart';

void main() {
  Widget reveal({required bool shown, required VoidCallback onTap}) =>
      pumpFluxerApp(
        disableAnimations: false,
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 200,
            child: GuildSidebarLineReveal(
              shown: shown,
              line: const SizedBox(height: 16, key: ValueKey<String>('line')),
              builder: (BuildContext context, Widget? line) => GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onTap,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const SizedBox(height: 20, width: 200),
                    ?line,
                  ],
                ),
              ),
            ),
          ),
        ),
      );

  testWidgets('reveals the line, grows the box and blocks taps meanwhile', (
    WidgetTester tester,
  ) async {
    int taps = 0;
    void onTap() => taps++;
    await tester.pumpWidget(reveal(shown: false, onTap: onTap));
    expect(tester.getSize(find.byType(GuildSidebarLineReveal)).height, 20);

    await tester.pumpWidget(reveal(shown: true, onTap: onTap));
    await tester.pump(const Duration(milliseconds: 50));
    final double growing = tester
        .getSize(find.byType(GuildSidebarLineReveal))
        .height;
    expect(growing, greaterThan(20));
    expect(growing, lessThan(36));
    await tester.tapAt(const Offset(10, 10));
    expect(taps, 0);

    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(GuildSidebarLineReveal)).height, 36);
    await tester.tapAt(const Offset(10, 10));
    expect(taps, 1);

    await tester.pumpWidget(reveal(shown: false, onTap: onTap));
    expect(find.byKey(const ValueKey<String>('line')), findsNothing);
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(GuildSidebarLineReveal)).height, 20);
  });
}
