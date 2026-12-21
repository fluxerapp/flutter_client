import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/domain/strip_item.dart';
import 'package:fluxer_app/features/shell/domain/tab_arrangement.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/group_chip.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/icon_button.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/strip.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_drop_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

class _Tabs extends LocationTabs {
  _Tabs(this._initial);

  final LocationTabsState _initial;

  @override
  LocationTabsState build() => _initial;

  final List<(String, SplitSide)> drops = <(String, SplitSide)>[];

  @override
  void activate(String id) => state = state.copyWith(activeId: id);

  @override
  void dropToSplit(String id, SplitSide side) => drops.add((id, side));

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

  @override
  void place(String id, StripSlot slot) => state = state.placed(id, slot);

  @override
  void shift(String id, int step) => state = state.shifted(id, step);

  @override
  void toggleGroupCollapsed(String id) {
    final TabGroup group = state.groupWithId(id)!;
    state = state.withGroup(group.copyWith(collapsed: !group.collapsed));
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
    bool showTabs = true,
    bool showNavigation = true,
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
            child: LocationTabStrip(
              controlSize: controlSize,
              hitHeight: controlSize,
              showTabs: showTabs,
              showNavigation: showNavigation,
            ),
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

  LocationTabsState grouped({bool collapsed = false}) => LocationTabsState(
    tabs: const <LocationTab>[
      LocationTab(id: '0', route: '/channels/1/0'),
      LocationTab(id: '1', route: '/channels/1/1', groupId: 'g'),
      LocationTab(id: '2', route: '/channels/1/2', groupId: 'g'),
      LocationTab(id: '3', route: '/channels/1/3'),
    ],
    groups: <TabGroup>[
      TabGroup(
        id: 'g',
        name: 'Work',
        color: TabGroupColor.teal,
        collapsed: collapsed,
      ),
    ],
    activeId: '0',
  );

  LocationTabsState read(WidgetTester tester) => ProviderScope.containerOf(
    tester.element(find.byType(LocationTabStrip)),
  ).read(locationTabsProvider);

  List<String> order(WidgetTester tester) =>
      read(tester).tabs.map((LocationTab tab) => tab.id).toList();

  Future<TestGesture> drag(
    WidgetTester tester,
    Finder from,
    Offset by, {
    PointerDeviceKind kind = PointerDeviceKind.mouse,
  }) async {
    final TestGesture gesture = await tester.startGesture(
      tester.getCenter(from),
      kind: kind,
    );
    if (kind == PointerDeviceKind.touch) {
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    }
    for (int step = 0; step < 10; step++) {
      await gesture.moveBy(by / 10);
      await tester.pump();
    }
    return gesture;
  }

  testWidgets('dragging with the mouse moves a tab', (tester) async {
    await pump(tester, tabs(4), width: 1200);
    final double step =
        tester.getTopLeft(find.text('channel-1')).dx -
        tester.getTopLeft(find.text('channel-0')).dx;
    final TestGesture gesture = await drag(
      tester,
      find.text('channel-0'),
      Offset(step * 2, 0),
    );
    expect(order(tester), <String>['0', '1', '2', '3']);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(order(tester), <String>['1', '2', '0', '3']);
    expect(read(tester).activeId, '0');
  });

  testWidgets('escape puts a dragged tab back', (tester) async {
    await pump(tester, tabs(4), width: 1200);
    final TestGesture gesture = await drag(
      tester,
      find.text('channel-0'),
      const Offset(400, 0),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await gesture.moveBy(const Offset(40, 0));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(order(tester), <String>['0', '1', '2', '3']);
  });

  testWidgets('closing a tab during a drag ends the drag', (tester) async {
    for (final String closed in <String>['0', '1']) {
      await tester.pumpWidget(const SizedBox.shrink());
      await pump(tester, tabs(4), width: 1200);
      final TestGesture gesture = await drag(
        tester,
        find.text('channel-1'),
        const Offset(600, 0),
      );
      ProviderScope.containerOf(
        tester.element(find.byType(LocationTabStrip)),
      ).read(locationTabsProvider.notifier).close(closed, evenIfPinned: true);
      await tester.pumpAndSettle();
      await gesture.moveBy(const Offset(20, 0));
      await gesture.up();
      await tester.pumpAndSettle();
      final List<String> left = <String>['0', '1', '2', '3']..remove(closed);
      expect(order(tester), left);

      final TestGesture next = await drag(
        tester,
        find.text('channel-${left.first}'),
        const Offset(900, 0),
      );
      await next.up();
      await tester.pumpAndSettle();
      expect(order(tester).last, left.first);
    }
  });

  testWidgets('a held tab can be moved by touch', (tester) async {
    await pump(tester, tabs(4), width: 1200);
    final TestGesture gesture = await drag(
      tester,
      find.text('channel-3'),
      const Offset(-700, 0),
      kind: PointerDeviceKind.touch,
    );
    await gesture.up();
    await tester.pumpAndSettle();
    expect(order(tester).first, '3');
  });

  testWidgets('dropping on a folded group adds the tab to it', (tester) async {
    await pump(tester, grouped(collapsed: true), width: 1200);
    expect(find.text('channel-1'), findsNothing);
    final Offset by =
        tester.getCenter(find.byType(TabGroupChip)) -
        tester.getCenter(
          find.ancestor(
            of: find.text('channel-3'),
            matching: find.byType(LocationTabView),
          ),
        );
    final TestGesture gesture = await drag(
      tester,
      find.ancestor(
        of: find.text('channel-3'),
        matching: find.byType(LocationTabView),
      ),
      by,
    );
    await gesture.up();
    await tester.pumpAndSettle();
    expect(read(tester).tabWithId('3')!.groupId, 'g');
  });

  testWidgets('a folded group is as wide as its content', (tester) async {
    await pump(
      tester,
      grouped(collapsed: true),
      activity: (mentions: 12, unread: true),
      width: 1200,
    );
    final Finder chip = find.byType(TabGroupChip);
    final Finder caret = find.descendant(
      of: chip,
      matching: find.byType(PhosphorIcon),
    );
    expect(
      tester.getTopLeft(find.text('Work')).dx - tester.getTopLeft(chip).dx,
      closeTo(8, 1),
    );
    expect(
      tester.getTopRight(chip).dx - tester.getCenter(caret).dx,
      closeTo(11, 1),
    );
  });

  testWidgets('a group folds on tap and says what it hides', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, grouped(), activity: (mentions: 2, unread: true));
    final String label = testL10n.tabsGroupLabel('Work', 2);
    expect(find.bySemanticsLabel(label), findsOneWidget);

    await tester.tap(find.byType(TabGroupChip));
    await tester.pumpAndSettle();
    expect(find.text('channel-1'), findsNothing);
    expect(
      find.bySemanticsLabel(testL10n.tabsWithMentions(label, 4)),
      findsOneWidget,
    );
    handle.dispose();
  });

  testWidgets('screen readers can move tabs and groups', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, grouped(), width: 1200);
    final SemanticsNode node = tester.getSemantics(
      find.bySemanticsLabel(testL10n.tabsGroupLabel('Work', 2)),
    );
    node.owner!.performAction(
      node.id,
      SemanticsAction.customAction,
      CustomSemanticsAction.getIdentifier(
        CustomSemanticsAction(label: testL10n.tabsShortcutMoveLeft),
      ),
    );
    await tester.pumpAndSettle();
    expect(order(tester), <String>['1', '2', '0', '3']);
    handle.dispose();
  });

  testWidgets('shows only the parts that are turned on', (tester) async {
    await pump(tester, tabs(2), showTabs: false);
    expect(find.byType(LocationTabView), findsNothing);
    expect(find.byType(LocationTabIconButton), findsNWidgets(2));

    await tester.pumpWidget(const SizedBox.shrink());
    await pump(tester, tabs(2), showNavigation: false);
    expect(find.byType(LocationTabView), findsNWidgets(2));
    expect(find.bySemanticsLabel(testL10n.tabsBack), findsNothing);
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

  group('split view', () {
    LocationTabsState paired() => const LocationTabsState(
      tabs: <LocationTab>[
        LocationTab(id: '0', route: '/channels/1/0'),
        LocationTab(id: '1', route: '/channels/1/1'),
        LocationTab(id: '2', route: '/channels/1/2'),
      ],
      activeId: '0',
      split: TabSplit(leftId: '0', rightId: '1'),
    );

    testWidgets('the pair sits joined and is read as in split view', (
      tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await pump(tester, paired(), activity: (mentions: 2, unread: true));

      final Rect left = tester.getRect(find.byType(LocationTabView).at(0));
      final Rect right = tester.getRect(find.byType(LocationTabView).at(1));
      expect(right.left, left.right);
      expect(
        find.bySemanticsLabel(testL10n.tabsSplitPane('channel-0')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(testL10n.tabsSplitPane('channel-1')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(testL10n.tabsWithMentions('channel-2', 2)),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('dragging a tab onto the content opens a split', (
      tester,
    ) async {
      await pump(tester, tabs(3));
      final ProviderContainer container = ProviderScope.containerOf(
        tester.element(find.byType(LocationTabStrip)),
      );
      container.read(splitDropAreaProvider).reader = () => (
        rect: const Rect.fromLTWH(0, 60, 900, 140),
        startInset: 0,
        rtl: false,
      );
      final TestGesture gesture = await tester.startGesture(
        tester.getCenter(find.text('channel-2')),
        kind: PointerDeviceKind.mouse,
      );
      for (final Offset to in const <Offset>[
        Offset(400, 40),
        Offset(700, 120),
        Offset(860, 150),
      ]) {
        await gesture.moveTo(to);
        await tester.pump();
      }
      expect(container.read(splitDropPreviewProvider), SplitSide.right);
      await gesture.up();
      await tester.pump();

      final _Tabs notifier =
          container.read(locationTabsProvider.notifier) as _Tabs;
      expect(notifier.drops, <(String, SplitSide)>[('2', SplitSide.right)]);
      expect(container.read(splitDropPreviewProvider), isNull);
    });

    testWidgets('holding a tab and dragging it down opens a split', (
      tester,
    ) async {
      await pump(tester, tabs(3));
      final ProviderContainer container = ProviderScope.containerOf(
        tester.element(find.byType(LocationTabStrip)),
      );
      container.read(splitDropAreaProvider).reader = () => (
        rect: const Rect.fromLTWH(0, 60, 900, 140),
        startInset: 0,
        rtl: false,
      );
      final Offset start = tester.getCenter(find.text('channel-2'));
      final TestGesture gesture = await tester.startGesture(start);
      await tester.pump(const Duration(milliseconds: 500));
      for (final Offset to in <Offset>[
        Offset(start.dx, 60),
        Offset(start.dx, 120),
        const Offset(860, 150),
      ]) {
        await gesture.moveTo(to);
        await tester.pump();
      }
      await gesture.up();
      await tester.pump();

      final _Tabs notifier =
          container.read(locationTabsProvider.notifier) as _Tabs;
      expect(notifier.drops, <(String, SplitSide)>[('2', SplitSide.right)]);
    });
  });
}
