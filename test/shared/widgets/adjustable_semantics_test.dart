import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/widgets/adjustable_semantics.dart';
import 'package:fluxer_app/shared/widgets/playback_seek_gesture_target.dart';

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
    home: Scaffold(
      body: Center(child: SizedBox(width: 200, child: child)),
    ),
  );
}

void main() {
  testWidgets('time slider speaks position and seeks by five seconds', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final List<Duration> seeks = <Duration>[];
    final List<double> fractions = <double>[];
    await tester.pumpWidget(
      _app(
        AdjustableSemantics.time(
          label: 'Playback position',
          position: const Duration(seconds: 65),
          duration: const Duration(minutes: 2),
          onSeek: seeks.add,
          child: PlaybackSeekGestureTarget(
            onSeekFraction: fractions.add,
            child: const SizedBox(height: 4, width: double.infinity),
          ),
        ),
      ),
    );

    final SemanticsNode node = tester.getSemantics(
      find.bySemanticsLabel('Playback position'),
    );
    final SemanticsData data = node.getSemanticsData();
    expect(data.flagsCollection.isSlider, isTrue);
    expect(data.value, '1 minute 5 seconds of 2 minutes');
    expect(data.increasedValue, '1 minute 10 seconds of 2 minutes');
    expect(data.decreasedValue, '1 minute of 2 minutes');
    expect(data.hasAction(SemanticsAction.tap), isFalse);

    tester.semantics.performAction(
      find.semantics.byLabel('Playback position'),
      SemanticsAction.increase,
    );
    tester.semantics.performAction(
      find.semantics.byLabel('Playback position'),
      SemanticsAction.decrease,
    );
    expect(seeks, <Duration>[
      const Duration(seconds: 70),
      const Duration(seconds: 60),
    ]);
    expect(fractions, isEmpty);
    handle.dispose();
  });

  testWidgets('percent slider steps by five percent and clamps', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final List<double> values = <double>[];
    await tester.pumpWidget(
      _app(
        AdjustableSemantics.percent(
          label: 'Volume',
          fraction: 0.98,
          onChanged: values.add,
          child: const SizedBox(height: 20),
        ),
      ),
    );

    final SemanticsData data = tester
        .getSemantics(find.bySemanticsLabel('Volume'))
        .getSemanticsData();
    expect(data.value, '98%');
    expect(data.increasedValue, '100%');
    tester.semantics.performAction(
      find.semantics.byLabel('Volume'),
      SemanticsAction.increase,
    );
    expect(values.single, 1.0);
    handle.dispose();
  });
}
