import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/notifications/domain/in_app_message.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/countdown.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/deck.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/slot.dart';
import 'package:fluxer_app/features/notifications/providers/in_app_queue_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/test_l10n.dart';

InAppMessage _n(String id, {String channelId = 'c1'}) => InAppMessage(
  messageId: id,
  channelId: channelId,
  title: 'Author $id',
  subtitle: 'Guild #general',
  body: 'Body $id',
  path: '/channels/g/$channelId/$id',
);

Widget _app({void Function(InAppMessage)? onOpen}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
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
        body: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 80, left: 12, right: 12),
            child: InAppNotificationDeck(onOpen: onOpen),
          ),
        ),
      ),
    ),
  );
}

InAppQueue _queue(WidgetTester tester) => ProviderScope.containerOf(
  tester.element(find.byType(InAppNotificationDeck)),
).read(inAppQueueProvider.notifier);

List<String> _ids(WidgetTester tester) => ProviderScope.containerOf(
  tester.element(find.byType(InAppNotificationDeck)),
).read(inAppQueueProvider).map((n) => n.messageId).toList();

Future<void> _animate(WidgetTester tester) async {
  await tester.pump();
  for (int i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  group('InAppNotificationDeck', () {
    testWidgets('shows the active notification after enqueue', (tester) async {
      await tester.pumpWidget(_app());
      _queue(tester).enqueue(_n('1'));
      await _animate(tester);
      expect(find.text('Body 1'), findsOneWidget);
      expect(find.textContaining('Author 1'), findsOneWidget);
      await tester.pump(InAppNotificationDeck.kDisplayDuration);
      await tester.pumpAndSettle();
    });

    testWidgets('advances to the next card after the display time', (
      tester,
    ) async {
      await tester.pumpWidget(_app());
      _queue(tester)
        ..enqueue(_n('1'))
        ..enqueue(_n('2'));
      await tester.pump();
      await tester.pump(
        InAppNotificationDeck.kDisplayDuration - const Duration(seconds: 1),
      );
      expect(_ids(tester), <String>['1', '2']);
      await tester.pump(const Duration(seconds: 1));
      await _animate(tester);
      expect(_ids(tester), <String>['2']);
      await tester.pump(InAppNotificationDeck.kDisplayDuration);
      await tester.pumpAndSettle();
      expect(_ids(tester), isEmpty);
      expect(find.byType(InAppNotificationSlot), findsNothing);
    });

    testWidgets('auto advance fades the card out in place', (tester) async {
      await tester.pumpWidget(_app());
      _queue(tester)
        ..enqueue(_n('1'))
        ..enqueue(_n('2'));
      await _animate(tester);
      final double startX = tester.getCenter(find.text('Body 1')).dx;
      await tester.pump(InAppNotificationDeck.kDisplayDuration);
      await tester.pump(const Duration(milliseconds: 150));
      expect(tester.getCenter(find.text('Body 1')).dx, closeTo(startX, 0.5));
      final Iterable<double> opacities = tester
          .widgetList<Opacity>(
            find.ancestor(
              of: find.text('Body 1'),
              matching: find.byType(Opacity),
            ),
          )
          .map((Opacity o) => o.opacity);
      expect(opacities.reduce(math.min), lessThan(1));
      await _animate(tester);
      expect(_ids(tester), <String>['2']);
      _queue(tester).clear();
      await tester.pumpAndSettle();
    });

    testWidgets('renders at most four slots for a long queue', (tester) async {
      await tester.pumpWidget(_app());
      for (int i = 0; i < 7; i++) {
        _queue(tester).enqueue(_n('$i'));
      }
      await tester.pump();
      expect(find.byType(InAppNotificationSlot), findsNWidgets(4));
      expect(
        tester
            .widgetList<InAppNotificationCountdown>(
              find.byType(InAppNotificationCountdown),
            )
            .where((InAppNotificationCountdown c) => c.progress != null),
        hasLength(1),
      );
      _queue(tester).clear();
      await tester.pumpAndSettle();
    });

    testWidgets('a left fling advances to the next card', (tester) async {
      await tester.pumpWidget(_app());
      _queue(tester)
        ..enqueue(_n('1'))
        ..enqueue(_n('2'));
      await _animate(tester);
      await tester.fling(find.text('Body 1'), const Offset(-200, 0), 1500);
      await _animate(tester);
      expect(_ids(tester), <String>['2']);
      _queue(tester).clear();
      await tester.pumpAndSettle();
    });

    testWidgets('a short drag springs back', (tester) async {
      await tester.pumpWidget(_app());
      _queue(tester)
        ..enqueue(_n('1'))
        ..enqueue(_n('2'));
      await _animate(tester);
      final Offset start = tester.getCenter(find.text('Body 1'));
      await tester.timedDragFrom(
        start,
        const Offset(-40, 0),
        const Duration(milliseconds: 400),
      );
      await _animate(tester);
      expect(_ids(tester), <String>['1', '2']);
      expect(tester.getCenter(find.text('Body 1')).dx, closeTo(start.dx, 1));
      _queue(tester).clear();
      await tester.pumpAndSettle();
    });

    testWidgets('holding the card pauses the timer', (tester) async {
      await tester.pumpWidget(_app());
      _queue(tester).enqueue(_n('1'));
      await _animate(tester);
      final TestGesture gesture = await tester.startGesture(
        tester.getCenter(find.text('Body 1')),
      );
      await tester.pump(const Duration(seconds: 8));
      expect(_ids(tester), <String>['1']);
      await gesture.cancel();
      await tester.pump(InAppNotificationDeck.kDisplayDuration);
      await tester.pumpAndSettle();
      expect(_ids(tester), isEmpty);
    });

    testWidgets('swiping up dismisses every card', (tester) async {
      await tester.pumpWidget(_app());
      _queue(tester)
        ..enqueue(_n('1'))
        ..enqueue(_n('2'))
        ..enqueue(_n('3'));
      await _animate(tester);
      await tester.fling(find.text('Body 1'), const Offset(0, -60), 1000);
      await _animate(tester);
      expect(_ids(tester), isEmpty);
    });

    testWidgets('tapping opens the message and clears its channel', (
      tester,
    ) async {
      final List<String> opened = <String>[];
      await tester.pumpWidget(
        _app(onOpen: (InAppMessage n) => opened.add(n.path)),
      );
      _queue(tester)
        ..enqueue(_n('1'))
        ..enqueue(_n('2', channelId: 'c2'))
        ..enqueue(_n('3'));
      await _animate(tester);
      await tester.tap(find.text('Body 1'));
      await _animate(tester);
      expect(opened, <String>['/channels/g/c1/1']);
      expect(_ids(tester), <String>['2']);
      _queue(tester).clear();
      await tester.pumpAndSettle();
    });

    testWidgets('exposes a live region with label and hint', (tester) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await tester.pumpWidget(_app());
      _queue(tester).enqueue(_n('1'));
      await _animate(tester);
      expect(
        find.bySemanticsLabel('Author 1, Guild #general, Body 1'),
        findsOneWidget,
      );
      final SemanticsNode node = tester.getSemantics(
        find.bySemanticsLabel('Author 1, Guild #general, Body 1'),
      );
      expect(
        node.hint,
        'Double tap to open. Swipe left for the next notification.',
      );
      expect(node.flagsCollection.isLiveRegion, isTrue);
      _queue(tester).clear();
      await tester.pumpAndSettle();
      handle.dispose();
    });
  });
}
