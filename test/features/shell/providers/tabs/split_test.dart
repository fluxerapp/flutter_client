import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/strip_item.dart';
import 'package:fluxer_app/features/shell/domain/tab_arrangement.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_candidates_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/open_test_device_database.dart';

class _Location extends Notifier<String> {
  @override
  String build() => '/channels/@me/friends-page';

  void visit(String route) {
    if (route != state) {
      state = route;
    }
  }
}

final NotifierProvider<_Location, String> _location =
    NotifierProvider<_Location, String>(_Location.new);

class _Router extends GoRouter {
  _Router(this._go)
    : super.routingConfig(
        routingConfig: ValueNotifier<RoutingConfig>(
          RoutingConfig(
            routes: <RouteBase>[
              GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
            ],
          ),
        ),
      );

  final void Function(String route) _go;

  @override
  void go(String location, {Object? extra}) =>
      _go(location == RoutePaths.meFriends ? RoutePaths.me : location);
}

bool _isConversation(String route) =>
    route.startsWith('/channels/@me/dm') || route.contains('/text');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DeviceDatabase device;
  late LocalSettingsStore settings;

  setUp(() {
    device = openTestDeviceDatabase();
    settings = LocalSettingsStore(() => device);
    addTearDown(settings.dispose);
  });

  ProviderContainer open() {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        sessionAccountIdProvider.overrideWithValue('a'),
        localSettingsStoreProvider.overrideWithValue(settings),
        locationTabsEnabledProvider.overrideWithValue(true),
        currentLocationProvider.overrideWith((Ref ref) => ref.watch(_location)),
        fluxerRouterProvider.overrideWith(
          (Ref ref) => _Router(ref.read(_location.notifier).visit),
        ),
        isSplitConversationProvider.overrideWith(
          (Ref ref, String route) => _isConversation(route),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(locationTabsProvider, (_, _) {});
    return container;
  }

  LocationTabs tabs(ProviderContainer c) =>
      c.read(locationTabsProvider.notifier);
  LocationTabsState state(ProviderContainer c) => c.read(locationTabsProvider);
  String idOf(ProviderContainer c, String route) =>
      state(c).tabs.firstWhere((LocationTab tab) => tab.route == route).id;

  ProviderContainer withTabs(List<String> routes) {
    final ProviderContainer c = open();
    for (final String route in routes.reversed) {
      tabs(c).openInBackground(route);
    }
    return c;
  }

  Future<void> visit(ProviderContainer c, String route) async {
    c.read(_location.notifier).visit(route);
    await pumpEventQueue();
  }

  test('only a conversation can go on the right', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/1/voice',
    ]);
    final String friends = state(c).activeId!;
    expect(tabs(c).canPair(friends, idOf(c, '/channels/@me/dm1')), isTrue);
    expect(tabs(c).canPair(friends, idOf(c, '/channels/1/voice')), isFalse);
    expect(tabs(c).canPair(friends, friends), isFalse);
  });

  test('two tabs of the same channel do not pair', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/@favorites/dm1/9',
    ]);
    expect(
      tabs(c).canPair(
        idOf(c, '/channels/@favorites/dm1/9'),
        idOf(c, '/channels/@me/dm1'),
      ),
      isFalse,
    );
  });

  test('opening a split joins the pair and focuses the right side', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/1/voice',
      '/channels/@me/dm1',
    ]);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');

    tabs(c).openSplit(friends, dm);

    expect(state(c).split, TabSplit(leftId: friends, rightId: dm));
    expect(state(c).tabs[1].id, dm);
    expect(state(c).shownSplit, isNotNull);
    expect(state(c).focusedTabId, dm);
  });

  test('the split is saved and restored, but not its focus', () {
    final ProviderContainer first = withTabs(<String>['/channels/@me/dm1']);
    final String friends = state(first).activeId!;
    final String dm = idOf(first, '/channels/@me/dm1');
    tabs(first)
      ..openSplit(friends, dm)
      ..setSplitRatio(0.7)
      ..saveSplit();
    first.dispose();

    final ProviderContainer second = open();
    expect(
      state(second).split,
      TabSplit(leftId: friends, rightId: dm, ratio: 0.7),
    );
    expect(state(second).splitFocus, SplitSide.left);
  });

  test('broken saved splits are dropped', () {
    settings.writeAccount(LocalSettingKeys.locationTabs, <String, Object?>{
      'active': 't1',
      'tabs': <Object?>[
        <String, Object?>{'id': 't1', 'route': '/channels/@me/dm1'},
      ],
      'split': <String, Object?>{'left': 't1', 'right': 'gone'},
    }, userId: 'a');
    expect(state(open()).split, isNull);
  });

  test('ratios stay between 20 and 80 percent', () {
    expect(TabSplit.clampRatio(0.05), TabSplit.kMinRatio);
    expect(TabSplit.clampRatio(0.95), TabSplit.kMaxRatio);
    expect(TabSplit.clampRatio(double.nan), TabSplit.kDefaultRatio);
    expect(
      TabSplit.tryFromJson(<String, Object?>{
        'left': 'a',
        'right': 'b',
        'ratio': 2,
      })?.ratio,
      TabSplit.kMaxRatio,
    );
  });

  test('selecting the right tab keeps the left page and focuses right', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c)
      ..openSplit(friends, dm)
      ..activate(idOf(c, '/channels/2/text'));
    expect(state(c).shownSplit, isNull);

    tabs(c).selectTab(dm);
    expect(state(c).activeId, friends);
    expect(state(c).focusedTabId, dm);

    tabs(c).selectTab(friends);
    expect(state(c).focusedTabId, friends);
  });

  test('reversing swaps the sides and the ratio', () async {
    final ProviderContainer c = withTabs(<String>[
      '/channels/2/text',
      '/channels/@me/dm1',
    ]);
    final String text = idOf(c, '/channels/2/text');
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c)
      ..activate(text)
      ..openSplit(text, dm)
      ..setSplitRatio(0.3);
    await pumpEventQueue();

    expect(tabs(c).canReverseSplit, isTrue);
    tabs(c).reverseSplit();
    await pumpEventQueue();

    expect(state(c).split?.leftId, dm);
    expect(state(c).split?.rightId, text);
    expect(state(c).split?.ratio, closeTo(0.7, 1e-9));
    expect(state(c).activeId, dm);
    expect(c.read(_location), '/channels/@me/dm1');
  });

  test('a page on the left cannot be reversed onto the right', () {
    final ProviderContainer c = withTabs(<String>['/channels/@me/dm1']);
    tabs(c).openSplit(state(c).activeId!, idOf(c, '/channels/@me/dm1'));
    expect(tabs(c).canReverseSplit, isFalse);
  });

  test('open as main view ends the split on the right tab', () async {
    final ProviderContainer c = withTabs(<String>['/channels/@me/dm1']);
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c)
      ..openSplit(state(c).activeId!, dm)
      ..openRightAsMain();
    await pumpEventQueue();
    expect(state(c).split, isNull);
    expect(state(c).activeId, dm);
    expect(c.read(_location), '/channels/@me/dm1');
  });

  test('toggle pairs with the nearest conversation after, then before', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/1/voice',
      '/channels/@me/dm2',
    ]);
    tabs(c).toggleSplit();
    expect(state(c).split?.rightId, idOf(c, '/channels/@me/dm1'));

    tabs(c).toggleSplit();
    expect(state(c).split, isNull);

    final String last = idOf(c, '/channels/@me/dm2');
    tabs(c)
      ..activate(last)
      ..toggleSplit();
    expect(state(c).split?.leftId, last);
    expect(state(c).split?.rightId, idOf(c, '/channels/@me/dm1'));
  });

  test('dropping a tab on the left puts it on the left', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String dm = idOf(c, '/channels/@me/dm1');
    final String text = idOf(c, '/channels/2/text');
    tabs(c).activate(dm);
    expect(tabs(c).canDropToSplit(text, SplitSide.right), isTrue);

    tabs(c).dropToSplit(text, SplitSide.left);

    expect(state(c).split?.leftId, text);
    expect(state(c).split?.rightId, dm);
    expect(state(c).splitFocus, SplitSide.left);
  });

  test('closing either tab ends the split', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c)
      ..openSplit(friends, dm)
      ..close(dm, evenIfPinned: false);
    expect(state(c).split, isNull);
    expect(state(c).splitFocus, SplitSide.left);
  });

  test('cycling and go-to count the pair as one stop', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String friends = state(c).activeId!;
    tabs(c)
      ..openSplit(friends, idOf(c, '/channels/@me/dm1'))
      ..cycle(1);
    expect(state(c).activeId, idOf(c, '/channels/2/text'));
    tabs(c).goTo(1);
    expect(state(c).activeId, friends);
    tabs(c).goTo(2);
    expect(state(c).activeId, idOf(c, '/channels/2/text'));
  });

  test('visiting the right tab place focuses it', () async {
    final ProviderContainer c = withTabs(<String>['/channels/@me/dm1']);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c).openSplit(friends, dm);
    tabs(c).focusSplitSide(SplitSide.left);

    await visit(c, '/channels/@me/dm1/55');

    expect(state(c).focusedTabId, dm);
    expect(state(c).tabWithId(dm)?.route, '/channels/@me/dm1/55');
    expect(state(c).activeId, friends);
    expect(c.read(_location), '/channels/@me/friends-page');
  });

  test('the pair moves into a group together', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c).openSplit(friends, dm);
    final String groupId = tabs(c).createGroup(friends)!;
    expect(state(c).tabWithId(dm)?.groupId, groupId);
    expect(state(c).tabsInGroup(groupId), hasLength(2));
  });

  test('a collapsed group keeps the shown right tab', () {
    final ProviderContainer c = withTabs(<String>['/channels/@me/dm1']);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c).openSplit(friends, dm);
    final String groupId = tabs(c).createGroup(friends)!;
    tabs(c).toggleGroupCollapsed(groupId);
    expect(
      state(c).stripItems.whereType<TabStripItem>().map(
        (TabStripItem item) => item.id,
      ),
      <String>[friends, dm],
    );
  });

  test('no drop slot sits between the pair', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    final String text = idOf(c, '/channels/2/text');
    tabs(c).openSplit(friends, dm);
    final StripSlots slots = state(c).slotsFor(text);
    expect(slots.slots.map((StripSlot slot) => slot.index), <int>[0, 2]);

    tabs(c).shift(dm, 1);
    expect(state(c).tabs.map((LocationTab tab) => tab.id), <String>[
      text,
      friends,
      dm,
    ]);
    expect(state(c).groups, isEmpty);
  });

  test('reaching a pinned right tab from elsewhere shows the pair', () async {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    final String text = idOf(c, '/channels/2/text');
    tabs(c)
      ..openSplit(friends, dm)
      ..togglePin(dm)
      ..activate(text);
    await pumpEventQueue();

    await visit(c, '/channels/@me/dm1');

    expect(state(c).activeId, friends);
    expect(state(c).focusedTabId, dm);
    expect(c.read(_location), '/channels/@me/friends-page');
  });

  test('a call route for the right tab does not take its place', () async {
    final ProviderContainer c = withTabs(<String>['/channels/@me/dm1']);
    final String friends = state(c).activeId!;
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c)
      ..openSplit(friends, dm)
      ..focusSplitSide(SplitSide.left);

    await visit(c, '/channels/@me/dm1/call');

    expect(state(c).tabWithId(dm)?.route, '/channels/@me/dm1');
    expect(state(c).focusedTabId, friends);
  });

  test('cycling from a focused right side moves past the pair', () {
    final ProviderContainer c = withTabs(<String>[
      '/channels/@me/dm1',
      '/channels/2/text',
    ]);
    final String friends = state(c).activeId!;
    tabs(c)
      ..openSplit(friends, idOf(c, '/channels/@me/dm1'))
      ..cycle(-1);
    expect(state(c).activeId, idOf(c, '/channels/2/text'));
  });

  test('open as main view saves once', () {
    final ProviderContainer c = withTabs(<String>['/channels/@me/dm1']);
    final String dm = idOf(c, '/channels/@me/dm1');
    tabs(c).openSplit(state(c).activeId!, dm);
    int changes = 0;
    c.listen(locationTabsProvider, (_, _) => changes++);
    tabs(c).openRightAsMain();
    expect(changes, 1);
    expect(state(c).split, isNull);
    expect(state(c).activeId, dm);
  });
}
