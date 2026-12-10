import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_confirm_modal.dart';
import 'package:fluxer_app/l10n/fluxer_localizations_delegates.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Widget buildTestApp({
  required GlobalKey<NavigatorState> rootNavigatorKey,
  required Widget child,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    child: MaterialApp(
      navigatorKey: rootNavigatorKey,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: child,
    ),
  );
}

Future<Completer<VoiceConnectionConfirmResult?>> pumpNestedNavModalOpener(
  WidgetTester tester, {
  required int otherDeviceCount,
  int connectionLimit = 5,
  bool stage = false,
}) async {
  final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> branchNavigatorKey =
      GlobalKey<NavigatorState>();
  final Completer<VoiceConnectionConfirmResult?> resultCompleter =
      Completer<VoiceConnectionConfirmResult?>();

  await tester.pumpWidget(
    buildTestApp(
      rootNavigatorKey: rootNavigatorKey,
      child: Navigator(
        key: branchNavigatorKey,
        onGenerateRoute: (RouteSettings settings) {
          return MaterialPageRoute<void>(
            builder: (BuildContext branchContext) {
              return Scaffold(
                body: Center(
                  child: ElevatedButton(
                    onPressed: () {
                      unawaited(
                        showVoiceConnectionConfirmModal(
                          branchContext,
                          otherDeviceCount: otherDeviceCount,
                          connectionLimit: connectionLimit,
                          stage: stage,
                        ).then(resultCompleter.complete),
                      );
                    },
                    child: const Text('Open'),
                  ),
                ),
              );
            },
          );
        },
      ),
    ),
  );

  return resultCompleter;
}

void main() {
  group('showVoiceConnectionConfirmModal', () {
    testWidgets('shows title and singular description', (tester) async {
      final Completer<VoiceConnectionConfirmResult?> resultCompleter =
          await pumpNestedNavModalOpener(tester, otherDeviceCount: 1);

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Voice connection confirmation'), findsOneWidget);
      expect(find.textContaining('1 other device'), findsOneWidget);

      await tester.tap(find.text("Do nothing, I don't want to join"));
      await tester.pumpAndSettle();

      expect(await resultCompleter.future, isNull);
    });

    testWidgets('switch button returns switchToThisDevice and closes modal', (
      tester,
    ) async {
      final Completer<VoiceConnectionConfirmResult?> resultCompleter =
          await pumpNestedNavModalOpener(tester, otherDeviceCount: 1);

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Switch to this device'));
      await tester.pumpAndSettle();

      expect(
        await resultCompleter.future,
        VoiceConnectionConfirmResult.switchToThisDevice,
      );
      expect(find.text('Voice connection confirmation'), findsNothing);
    });

    testWidgets('just join button returns justJoin and closes modal', (
      tester,
    ) async {
      final Completer<VoiceConnectionConfirmResult?> resultCompleter =
          await pumpNestedNavModalOpener(tester, otherDeviceCount: 1);

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Just join (keep other connections)'));
      await tester.pumpAndSettle();

      expect(
        await resultCompleter.future,
        VoiceConnectionConfirmResult.justJoin,
      );
      expect(find.text('Voice connection confirmation'), findsNothing);
    });

    testWidgets('cancel button returns null and closes modal', (tester) async {
      final Completer<VoiceConnectionConfirmResult?> resultCompleter =
          await pumpNestedNavModalOpener(tester, otherDeviceCount: 1);

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.text("Do nothing, I don't want to join"));
      await tester.pumpAndSettle();

      expect(await resultCompleter.future, isNull);
      expect(find.text('Voice connection confirmation'), findsNothing);
    });

    testWidgets('offers only the switch in a stage at its limit', (
      tester,
    ) async {
      await pumpNestedNavModalOpener(
        tester,
        otherDeviceCount: 1,
        connectionLimit: 1,
        stage: true,
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          "You're already in this stage on another device. "
          'Switch to this device or cancel.',
        ),
        findsOneWidget,
      );
      expect(find.text('Switch to this device'), findsOneWidget);
      expect(find.text('Just join (keep other connections)'), findsNothing);
    });

    testWidgets('offers only the switch in a voice channel at its limit', (
      tester,
    ) async {
      await pumpNestedNavModalOpener(
        tester,
        otherDeviceCount: 2,
        connectionLimit: 2,
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.textContaining('all 2 allowed connections'), findsOneWidget);
      expect(find.text('Switch to this device'), findsOneWidget);
      expect(find.text('Just join (keep other connections)'), findsNothing);
    });

    testWidgets('header close button returns null and closes modal', (
      tester,
    ) async {
      final Completer<VoiceConnectionConfirmResult?> resultCompleter =
          await pumpNestedNavModalOpener(tester, otherDeviceCount: 1);

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(PhosphorIconsBold.x));
      await tester.pumpAndSettle();

      expect(await resultCompleter.future, isNull);
      expect(find.text('Voice connection confirmation'), findsNothing);
    });
  });
}
