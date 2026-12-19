import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/strip.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

class _Tabs extends LocationTabs {
  _Tabs(this._initial);

  final LocationTabsState _initial;

  @override
  LocationTabsState build() => _initial;

  @override
  void activate(String id) => state = state.copyWith(activeId: id);

  @override
  void close(String id, {required bool evenIfPinned}) {
    if (!state.canClose(id, evenIfPinned: evenIfPinned)) {
      return;
    }
    final List<LocationTab> tabs = state.tabs
        .where((LocationTab tab) => tab.id != id)
        .toList();
    state = state.copyWith(tabs: tabs, activeId: tabs.first.id);
  }
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

void main() {
  LocationTabsState tabs(int count, {int? pinned}) => LocationTabsState(
    tabs: <LocationTab>[
      for (int i = 0; i < count; i++)
        LocationTab(id: '$i', route: '/channels/1/$i', pinned: i == pinned),
    ],
    activeId: '0',
  );

  Future<void> pump(
    WidgetTester tester,
    LocationTabsState state, {
    double width = 900,
    double controlSize = 28,
    ({int mentions, bool unread}) activity = (mentions: 0, unread: false),
  }) async {
    await tester.binding.setSurfaceSize(Size(width, 200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
          locationTabsProvider.overrideWith(() => _Tabs(state)),
          locationTabDescriptionProvider.overrideWith(
            (_, String route) => LocationTabChannelDescription(
              name: 'channel-${route.split('/').last}',
              type: ChannelType.guildText,
            ),
          ),
          locationTabUnreadProvider.overrideWith((_, _) => activity),
        ],
        child: Scaffold(
          body: SizedBox(
            height: 44,
            child: LocationTabStrip(controlSize: controlSize),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  testWidgets('activates a tab on tap', (tester) async {
    await pump(tester, tabs(3));
    await tester.tap(find.text('channel-2'));
    await tester.pump();
    expect(
      tester.widget<LocationTabView>(find.byType(LocationTabView).last).tab.id,
      '2',
    );
  });

  testWidgets('says the tab name, unread state and position', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, tabs(2), activity: (mentions: 3, unread: true));

    expect(
      find.bySemanticsLabel(testL10n.tabsWithMentions('channel-1', 3)),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('channel-0'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('arrow keys move and delete closes a tab', (tester) async {
    await pump(tester, tabs(3));
    Focus.of(tester.element(find.text('channel-0'))).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.delete);
    await tester.pump();

    expect(find.text('channel-1'), findsNothing);
    expect(find.text('channel-2'), findsOneWidget);
  });

  testWidgets('a middle click closes, except on a pinned tab', (tester) async {
    await pump(tester, tabs(3, pinned: 2));
    await tester.tap(find.text('channel-2'), buttons: kMiddleMouseButton);
    await tester.pump();
    expect(find.text('channel-2'), findsOneWidget);

    await tester.tap(find.text('channel-1'), buttons: kMiddleMouseButton);
    await tester.pump();
    expect(find.text('channel-1'), findsNothing);
  });

  testWidgets('nine tabs fit a narrow window without overflow', (tester) async {
    await pump(tester, tabs(9), width: 420);
    expect(tester.takeException(), isNull);
    expect(find.byType(LocationTabView), findsNWidgets(9));
  });

  testWidgets('touch strips enlarge the tap area, not the highlight', (
    tester,
  ) async {
    await pump(tester, tabs(2), controlSize: 44);
    final Finder tab = find.byType(LocationTabView).first;
    expect(tester.getSize(tab).height, 44);
    final Finder highlight = find.descendant(
      of: tab,
      matching: find.byWidgetPredicate(
        (Widget widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color != null,
      ),
    );
    expect(tester.getSize(highlight.first).height, 28);

    await tester.tapAt(tester.getTopRight(tab) + const Offset(-4, 4));
    await tester.pump();
    expect(find.text('channel-0'), findsNothing);
  });
}
