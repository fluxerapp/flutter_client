import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/desktop/body.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/test_l10n.dart';

final List<QuickSwitcherResult> _results = <QuickSwitcherResult>[
  QuickSwitcherHeaderResult(
    title: testL10n.quickSwitcherSectionPreviousChannels,
  ),
  const QuickSwitcherTextChannelResult(
    title: 'general',
    channelId: '10',
    guildId: 'g1',
    subtitle: 'Guild',
  ),
  const QuickSwitcherTextChannelResult(
    title: 'news',
    channelId: '11',
    guildId: 'g1',
    subtitle: 'Guild',
  ),
  QuickSwitcherHeaderResult(title: testL10n.quickSwitcherSectionUnreadChannels),
  const QuickSwitcherTextChannelResult(
    title: 'art',
    channelId: '12',
    guildId: 'g1',
    subtitle: 'Guild',
  ),
];

class _FakeQuickSwitcher extends QuickSwitcher {
  _FakeQuickSwitcher([this.results = const <QuickSwitcherResult>[]]);

  final List<QuickSwitcherResult> results;

  @override
  QuickSwitcherState build() => QuickSwitcherState(
    isOpen: true,
    results: results,
    selectedIndex: results.isEmpty ? -1 : 1,
    l10n: testL10n,
    candidateSets: QuickSwitcherCandidateSets(
      users: const [],
      groupDms: const [],
      textChannels: const [],
      voiceChannels: const [],
      guilds: const [],
      virtualGuilds: const [],
      settings: const [],
    ),
  );

  @override
  void setQuery(String query) {
    state = state.copyWith(query: query);
  }
}

class _Tabs extends LocationTabs {
  int opened = 0;

  @override
  LocationTabsState build() => const LocationTabsState();

  @override
  Future<void> openingNewTab(Future<void> Function() navigate) async =>
      opened++;
}

class _EscapeRecorder {
  int escapes = 0;
}

Future<_EscapeRecorder> _pumpBody(
  WidgetTester tester, {
  List<QuickSwitcherResult>? results,
  _Tabs? tabs,
}) async {
  final _EscapeRecorder recorder = _EscapeRecorder();
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: coreTestProviderOverrides(
        extra: [
          inputModalityOverride(touch: false),
          if (tabs != null) ...[
            locationTabsEnabledProvider.overrideWithValue(true),
            locationTabsProvider.overrideWith(() => tabs),
          ],
          quickSwitcherProvider.overrideWith(
            () => _FakeQuickSwitcher(results ?? _results),
          ),
        ],
      ),
      child: MaterialApp(
        locale: kTestLocale,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        home: Scaffold(
          body: Focus(
            onKeyEvent: (FocusNode node, KeyEvent event) {
              if (event is KeyDownEvent &&
                  event.logicalKey == LogicalKeyboardKey.escape) {
                recorder.escapes++;
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: Center(
              child: SizedBox(
                width: QuickSwitcherDesktopBody.kWidth,
                child: QuickSwitcherDesktopBody(onClose: () {}),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return recorder;
}

EditableText _input(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText));

void main() {
  testWidgets('middle click, or the command key, opens a result in a new tab', (
    WidgetTester tester,
  ) async {
    final _Tabs tabs = _Tabs();
    await _pumpBody(tester, tabs: tabs);
    final LogicalKeyboardKey command =
        defaultTargetPlatform == TargetPlatform.macOS
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft;

    await tester.sendKeyDownEvent(command);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(command);
    await tester.pump();
    expect(tabs.opened, 1);

    await tester.tap(
      find.text('news'),
      buttons: kMiddleMouseButton,
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    expect(tabs.opened, 2);

    await tester.sendKeyDownEvent(command);
    await tester.tap(find.text('news'), kind: PointerDeviceKind.mouse);
    await tester.pump();
    expect(tabs.opened, 3);

    await tester.sendKeyUpEvent(command);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('Escape clears the query before it closes the switcher', (
    WidgetTester tester,
  ) async {
    final _EscapeRecorder recorder = await _pumpBody(tester);
    await tester.enterText(find.byType(EditableText), 'gen');
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();

    expect(_input(tester).controller.text, isEmpty);
    expect(recorder.escapes, 0);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();

    expect(recorder.escapes, 1);
  });

  testWidgets('typing while a row has focus goes to the search input', (
    WidgetTester tester,
  ) async {
    await _pumpBody(tester);
    Focus.of(tester.element(find.text('news'))).requestFocus();
    await tester.pump();
    expect(_input(tester).focusNode.hasFocus, isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
    await tester.pump();

    expect(_input(tester).controller.text, 'a');
    expect(_input(tester).focusNode.hasFocus, isTrue);
  });

  testWidgets('rows tell screen readers their place in the list', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pumpBody(tester);

    for (int position = 1; position <= 3; position++) {
      expect(
        find.bySemanticsLabel(
          RegExp(
            RegExp.escape(testL10n.quickSwitcherResultPosition(position, 3)),
          ),
        ),
        findsOneWidget,
      );
    }
    semantics.dispose();
  });

  testWidgets(
    'keeps a fixed height and shows the recent channels empty state',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await _pumpBody(tester, results: const <QuickSwitcherResult>[]);

      expect(tester.getSize(find.byType(QuickSwitcherDesktopBody)).height, 432);
      expect(
        find.text(testL10n.quickSwitcherRecentChannelsEmpty),
        findsOneWidget,
      );
      expect(find.text(testL10n.quickSwitcherEmptyHint), findsNothing);

      await tester.enterText(find.byType(EditableText), 'zzz');
      await tester.pump();

      expect(find.text(testL10n.quickSwitcherNoMatchesFound), findsOneWidget);
      expect(find.text(testL10n.quickSwitcherEmptyHint), findsOneWidget);
      expect(tester.getSize(find.byType(QuickSwitcherDesktopBody)).height, 432);
    },
  );

  testWidgets('the empty state is announced as a live region', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pumpBody(tester, results: const <QuickSwitcherResult>[]);

    expect(
      tester.getSemantics(find.text(testL10n.quickSwitcherRecentChannelsEmpty)),
      isSemantics(
        label: testL10n.quickSwitcherRecentChannelsEmpty,
        isLiveRegion: true,
      ),
    );
    semantics.dispose();
  });
}
