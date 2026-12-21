import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/app_location_persistence.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/strip_item.dart';
import 'package:fluxer_app/features/shell/domain/tab_arrangement.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_candidates_provider.dart';

final NotifierProvider<LocationTabs, LocationTabsState> locationTabsProvider =
    NotifierProvider<LocationTabs, LocationTabsState>(LocationTabs.new);

enum OpenTabResult { opened, limitReached }

class LocationTabs extends Notifier<LocationTabsState> {
  static int _lastId = 0;

  static const Duration _kRouteWait = Duration(seconds: 1);

  String? _expectedRoute;
  bool _newTabRequested = false;
  bool _nextRouteOpensTab = false;
  Completer<void>? _newTabLanded;

  @override
  LocationTabsState build() {
    ref.listen<String>(
      currentLocationProvider,
      (_, String location) => _onRouteChanged(location),
    );
    final String current = settledTabRoute(ref.read(currentLocationProvider));
    final LocationTabsState stored = _read();
    if (stored.tabs.isEmpty) {
      final LocationTab first = LocationTab(
        id: _newId(),
        route: _isTabRoute(current) ? current : RoutePaths.me,
      );
      return stored.copyWith(tabs: <LocationTab>[first], activeId: first.id);
    }
    final LocationTab? active = stored.activeTab;
    if (active != null && _isTabRoute(current) && active.route != current) {
      return _routed(stored, current);
    }
    return stored;
  }

  static String _newId() {
    _lastId += 1;
    return '${DateTime.now().microsecondsSinceEpoch}-$_lastId';
  }

  bool _isTabRoute(String route) =>
      isNavigableAppLocation(route) && !route.startsWith('/settings/');

  LocationTabsState _read() {
    final String? accountId = ref.read(sessionAccountIdProvider);
    if (accountId == null) {
      return const LocationTabsState();
    }
    final Map<String, Object?> json = ref
        .read(localSettingsStoreProvider)
        .readAccount(LocalSettingKeys.locationTabs, userId: accountId);
    final Object? raw = json['tabs'];
    final Object? rawGroups = json['groups'];
    final List<TabGroup> groups = <TabGroup>[
      if (rawGroups is List)
        for (final Object? entry in rawGroups) ?TabGroup.tryFromJson(entry),
    ];
    final Set<String> groupIds = <String>{
      for (final TabGroup group in groups) group.id,
    };
    final Set<String> ids = <String>{};
    final List<LocationTab> tabs = <LocationTab>[
      if (raw is List)
        for (final LocationTab tab
            in raw
                .map(LocationTab.tryFromJson)
                .nonNulls
                .where((LocationTab tab) => ids.add(tab.id))
                .take(kMaxLocationTabs))
          if (groupIds.contains(tab.groupId)) tab else tab.inGroup(null),
    ];
    final Object? activeId = json['active'];
    final bool known = tabs.any((LocationTab tab) => tab.id == activeId);
    return LocationTabsState(
      groups: groups,
      split: TabSplit.tryFromJson(json['split']),
      activeId: known ? activeId! as String : tabs.firstOrNull?.id,
      newTabTarget:
          NewTabTarget.values.asNameMap()[json['newTab']] ??
          NewTabTarget.quickSwitcher,
    ).withTabs(tabs);
  }

  void _commit(LocationTabsState next) {
    state = next;
    final String? accountId = ref.read(sessionAccountIdProvider);
    if (accountId == null) {
      return;
    }
    ref.read(localSettingsStoreProvider).writeAccount(
      LocalSettingKeys.locationTabs,
      <String, Object?>{
        'active': next.activeId,
        'newTab': next.newTabTarget.name,
        'split': ?next.split?.toJson(),
        'groups': <Object?>[
          for (final TabGroup group in next.groups) group.toJson(),
        ],
        'tabs': <Object?>[
          for (final LocationTab tab in next.tabs) tab.toJson(),
        ],
      },
      userId: accountId,
    );
  }

  void _onRouteChanged(String route) {
    if (!_isTabRoute(route) || state.activeTab == null) {
      return;
    }
    final LocationTabsState next = _routed(state, settledTabRoute(route));
    if (!identical(next, state)) {
      _commit(next);
    }
  }

  LocationTabsState _routed(LocationTabsState current, String route) {
    final LocationTab tab = current.activeTab!;
    final bool expected = _expectedRoute == route;
    _expectedRoute = null;
    if (route == tab.route) {
      return current;
    }
    if (_nextRouteOpensTab) {
      _nextRouteOpensTab = false;
      _newTabLanded?.complete();
      _newTabLanded = null;
      return _canOpen(current, route)
          ? _opened(current, route)
          : _refused(current, tab);
    }
    if (expected) {
      return _replaced(current, tab.copyWith(route: route));
    }
    if (!ref.read(locationTabsEnabledProvider)) {
      return _replaced(current, _visited(tab, route));
    }
    final TabSplit? shown = current.shownSplit;
    final LocationTab? right = shown == null
        ? null
        : current.tabWithId(shown.rightId);
    if (right != null &&
        sameTabPlace(route, right.route) &&
        classifyRoute(Uri.parse(route).path) != RouteKind.dmCall) {
      scheduleMicrotask(() {
        if (ref.mounted) {
          _navigate(tab.route);
        }
      });
      return _replaced(
        current,
        _visited(right, route),
      ).copyWith(splitFocus: SplitSide.right);
    }
    if (shown != null) {
      return _routedInMain(
        current.copyWith(splitFocus: SplitSide.left),
        tab,
        route,
      );
    }
    return _routedInMain(current, tab, route);
  }

  LocationTabsState _routedInMain(
    LocationTabsState current,
    LocationTab tab,
    String route,
  ) {
    final LocationTab? pinned = _pinnedAt(current, route, except: tab.id);
    if (pinned != null) {
      return _activated(_replaced(current, _visited(pinned, route)), pinned.id);
    }
    if (tab.pinned && locationTabPlace(route) != locationTabPlace(tab.route)) {
      return _leftPinned(current, tab, route);
    }
    return _replaced(current, _visited(tab, route));
  }

  LocationTab _visited(LocationTab tab, String route) => route == tab.route
      ? tab
      : tab.copyWith(
          route: route,
          back: boundedTabHistory(<String>[...tab.back, tab.route]),
          forward: const <String>[],
        );

  LocationTab? _pinnedAt(
    LocationTabsState current,
    String route, {
    required String except,
  }) {
    final String place = locationTabPlace(route);
    return current.tabs
        .where(
          (LocationTab tab) =>
              tab.pinned &&
              tab.id != except &&
              locationTabPlace(tab.route) == place,
        )
        .firstOrNull;
  }

  LocationTab? _tabWithRoute(String route, LocationTabsState current) =>
      current.tabs.where((LocationTab tab) => tab.route == route).firstOrNull;

  LocationTabsState _opened(
    LocationTabsState current,
    String route, {
    List<String> back = const <String>[],
  }) {
    final LocationTab? existing = _tabWithRoute(route, current);
    if (existing != null) {
      return _activated(current, existing.id);
    }
    return _added(current, route, back: back);
  }

  LocationTabsState _activated(LocationTabsState current, String id) {
    final TabSplit? pair = current.pairedSplit;
    final LocationTab? left = pair == null
        ? null
        : current.tabWithId(pair.leftId);
    if (pair == null ||
        left == null ||
        pair.rightId != id ||
        !_isCandidateIn(current, id)) {
      return current.copyWith(activeId: id);
    }
    scheduleMicrotask(() {
      if (ref.mounted) {
        _navigate(left.route);
      }
    });
    return current.copyWith(activeId: left.id, splitFocus: SplitSide.right);
  }

  LocationTabsState _added(
    LocationTabsState current,
    String route, {
    List<String> back = const <String>[],
    List<String> forward = const <String>[],
  }) {
    final LocationTab tab = LocationTab(
      id: _newId(),
      route: route,
      back: boundedTabHistory(back),
      forward: forward,
      groupId: current.activeTab?.groupId,
    );
    return current
        .copyWith(activeId: tab.id)
        .withTabs(
          <LocationTab>[...current.tabs]..insert(current.activeIndex + 1, tab),
        );
  }

  void requestNewTab() => _newTabRequested = true;

  void cancelNewTab() => _newTabRequested = false;

  bool takeNewTabRequest() {
    final bool requested = _newTabRequested;
    _newTabRequested = false;
    return requested;
  }

  Future<void> openingNewTab(Future<void> Function() navigate) async {
    final Completer<void> landed = _newTabLanded = Completer<void>();
    _nextRouteOpensTab = true;
    try {
      await navigate();
      await landed.future.timeout(_kRouteWait, onTimeout: () {});
    } finally {
      if (identical(_newTabLanded, landed)) {
        _newTabLanded = null;
        _nextRouteOpensTab = false;
      }
    }
  }

  LocationTabsState _leftPinned(
    LocationTabsState current,
    LocationTab pinned,
    String route,
  ) {
    return _canOpen(current, route)
        ? _opened(current, route, back: <String>[...pinned.back, pinned.route])
        : _refused(current, pinned);
  }

  bool _canOpen(LocationTabsState current, String route) =>
      !current.atLimit || _tabWithRoute(route, current) != null;

  LocationTabsState _refused(LocationTabsState current, LocationTab from) {
    scheduleMicrotask(() {
      if (ref.mounted) {
        _navigate(from.route);
      }
    });
    return current.copyWith(limitRefusals: current.limitRefusals + 1);
  }

  LocationTab _stepBack(LocationTab tab) => tab.copyWith(
    route: tab.back.last,
    back: tab.back.sublist(0, tab.back.length - 1),
    forward: boundedTabHistory(<String>[...tab.forward, tab.route]),
  );

  LocationTab _stepForward(LocationTab tab) => tab.copyWith(
    route: tab.forward.last,
    forward: tab.forward.sublist(0, tab.forward.length - 1),
    back: boundedTabHistory(<String>[...tab.back, tab.route]),
  );

  LocationTabsState _replaced(LocationTabsState current, LocationTab tab) =>
      current.copyWith(
        tabs: <LocationTab>[
          for (final LocationTab existing in current.tabs)
            if (existing.id == tab.id) tab else existing,
        ],
      );

  void _navigate(String route) {
    if (settledTabRoute(ref.read(currentLocationProvider)) == route) {
      _expectedRoute = null;
      return;
    }
    _expectedRoute = route;
    ref
        .read(fluxerRouterProvider)
        .go(route == RoutePaths.me ? RoutePaths.meFriends : route);
  }

  void activate(String id) {
    final TabSplit? pair = _paired;
    final bool toRight = pair != null && pair.rightId == id;
    final LocationTab? tab = state.tabWithId(toRight ? pair.leftId : id);
    if (tab == null) {
      return;
    }
    if (!toRight && tab.id == state.activeId) {
      return;
    }
    _commit(
      state.copyWith(
        activeId: tab.id,
        splitFocus: toRight ? SplitSide.right : null,
      ),
    );
    _navigate(tab.route);
  }

  void selectTab(String id) {
    activate(id);
    if (id == state.split?.leftId) {
      focusSplitSide(SplitSide.left);
    }
  }

  bool _isCandidate(String id) => _isCandidateIn(state, id);

  bool _isCandidateIn(LocationTabsState current, String id) {
    final LocationTab? tab = current.tabWithId(id);
    return tab != null &&
        ref.container.read(isSplitConversationProvider(tab.route));
  }

  TabSplit? get _paired {
    final TabSplit? pair = state.pairedSplit;
    return pair != null && _isCandidate(pair.rightId) ? pair : null;
  }

  bool canPair(String leftId, String rightId) {
    final LocationTab? left = state.tabWithId(leftId);
    final LocationTab? right = state.tabWithId(rightId);
    return left != null &&
        right != null &&
        leftId != rightId &&
        _isCandidate(rightId) &&
        !sameTabPlace(left.route, right.route);
  }

  void openSplit(String leftId, String rightId) {
    final LocationTab? left = state.tabWithId(leftId);
    if (left == null || !canPair(leftId, rightId)) {
      return;
    }
    final bool switching = state.activeId != leftId;
    _commit(
      state
          .copyWith(
            split: () => TabSplit(leftId: leftId, rightId: rightId),
            activeId: leftId,
            splitFocus: SplitSide.right,
          )
          .withTabs(state.tabs, anchorId: leftId),
    );
    if (switching) {
      _navigate(left.route);
    }
  }

  void exitSplit() {
    if (state.split == null) {
      return;
    }
    _commit(state.copyWith(split: () => null, splitFocus: SplitSide.left));
  }

  void openRightAsMain() {
    final TabSplit? pair = state.split;
    final LocationTab? right = pair == null
        ? null
        : state.tabWithId(pair.rightId);
    if (right == null) {
      return;
    }
    final bool switching = state.activeId != right.id;
    _commit(
      state.copyWith(
        split: () => null,
        splitFocus: SplitSide.left,
        activeId: right.id,
      ),
    );
    if (switching) {
      _navigate(right.route);
    }
  }

  bool get canReverseSplit {
    final TabSplit? pair = state.split;
    return pair != null && canPair(pair.rightId, pair.leftId);
  }

  void reverseSplit() {
    final TabSplit? pair = state.split;
    final LocationTab? right = pair == null
        ? null
        : state.tabWithId(pair.rightId);
    if (pair == null || right == null || !canReverseSplit) {
      return;
    }
    final bool showing = state.shownSplit != null;
    final LocationTabsState reversed = state
        .copyWith(split: () => pair.reversed)
        .withTabs(state.tabs, anchorId: pair.rightId);
    if (!showing) {
      _commit(reversed);
      return;
    }
    _commit(
      reversed.copyWith(
        activeId: pair.rightId,
        splitFocus: state.splitFocus == SplitSide.left
            ? SplitSide.right
            : SplitSide.left,
      ),
    );
    _navigate(right.route);
  }

  bool canDropToSplit(String id, SplitSide side) {
    final String? activeId = state.activeId;
    if (activeId == null) {
      return false;
    }
    return side == SplitSide.right
        ? canPair(activeId, id)
        : canPair(id, activeId);
  }

  void dropToSplit(String id, SplitSide side) {
    final String? activeId = state.activeId;
    if (activeId == null || !canDropToSplit(id, side)) {
      return;
    }
    if (side == SplitSide.right) {
      openSplit(activeId, id);
      return;
    }
    openSplit(id, activeId);
    focusSplitSide(SplitSide.left);
  }

  void focusSplitSide(SplitSide side) {
    if (state.shownSplit != null && state.splitFocus != side) {
      state = state.copyWith(splitFocus: side);
    }
  }

  void setSplitRatio(double ratio) {
    final TabSplit? pair = state.split;
    if (pair != null) {
      state = state.copyWith(split: () => pair.withRatio(ratio));
    }
  }

  void saveSplit() => _commit(state);

  void toggleSplit() {
    if (state.shownSplit != null) {
      exitSplit();
      return;
    }
    final int index = state.activeIndex;
    if (index < 0) {
      return;
    }
    final String activeId = state.tabs[index].id;
    final LocationTab? partner = <LocationTab>[
      ...state.tabs.skip(index + 1),
      ...state.tabs.take(index).toList().reversed,
    ].where((LocationTab tab) => canPair(activeId, tab.id)).firstOrNull;
    if (partner != null) {
      openSplit(activeId, partner.id);
    }
  }

  OpenTabResult openInBackground(String target) {
    final String route = settledTabRoute(target);
    if (_tabWithRoute(route, state) != null) {
      return OpenTabResult.opened;
    }
    if (state.atLimit) {
      return OpenTabResult.limitReached;
    }
    _commit(_opened(state, route).copyWith(activeId: state.activeId));
    return OpenTabResult.opened;
  }

  void openHome() {
    if (!state.atLimit) {
      _commit(_added(state, RoutePaths.me));
      _navigate(RoutePaths.me);
    }
  }

  void duplicateActive() {
    final LocationTab? source = state.activeTab;
    if (source != null && !state.atLimit) {
      _commit(
        _added(state, source.route, back: source.back, forward: source.forward),
      );
    }
  }

  void setNewTabTarget(NewTabTarget target) =>
      _commit(state.copyWith(newTabTarget: target));

  void close(String id, {required bool evenIfPinned}) {
    if (!state.canClose(id, evenIfPinned: evenIfPinned)) {
      return;
    }
    final int index = state.tabs.indexWhere((LocationTab tab) => tab.id == id);
    final bool wasActive = id == state.activeId;
    final List<LocationTab> tabs = <LocationTab>[...state.tabs]
      ..removeAt(index);
    _closed(tabs, wasActive ? index : null);
  }

  void _closed(List<LocationTab> tabs, int? closedActiveIndex) {
    if (closedActiveIndex == null) {
      _commit(state.withTabs(tabs));
      return;
    }
    final LocationTab next =
        tabs[closedActiveIndex < tabs.length
            ? closedActiveIndex
            : closedActiveIndex - 1];
    _commit(state.copyWith(activeId: next.id).withTabs(tabs));
    _navigate(next.route);
  }

  void closeGroup(String id) {
    if (!state.canCloseGroup(id)) {
      return;
    }
    final int index = state.tabs.indexWhere(
      (LocationTab tab) => tab.groupId == id,
    );
    if (index < 0) {
      return;
    }
    _closed(
      state.tabs.where((LocationTab tab) => tab.groupId != id).toList(),
      state.activeTab?.groupId == id ? index : null,
    );
  }

  String? createGroup(String tabId) {
    if (state.tabWithId(tabId) == null) {
      return null;
    }
    final String groupId = _newId();
    _commit(state.withNewGroup(tabId, groupId: groupId));
    return groupId;
  }

  void addToGroup(String tabId, String groupId) =>
      _commit(state.withTabInGroup(tabId, groupId));

  void removeFromGroup(String tabId) => _commit(state.withTabUngrouped(tabId));

  void ungroup(String id) => _commit(state.withoutGroup(id));

  void editGroup(
    String id, {
    required String name,
    required TabGroupColor color,
  }) {
    final TabGroup? group = state.groupWithId(id);
    if (group != null) {
      _commit(state.withGroup(group.copyWith(name: name.trim(), color: color)));
    }
  }

  void toggleGroupCollapsed(String id) {
    final TabGroup? group = state.groupWithId(id);
    if (group != null) {
      _commit(state.withGroup(group.copyWith(collapsed: !group.collapsed)));
    }
  }

  void place(String id, StripSlot slot) => _commit(state.placed(id, slot));

  void shift(String id, int step) => _commit(state.shifted(id, step));

  void closeOthers(String id) =>
      _keep(id, (int index, LocationTab tab) => tab.id == id || tab.pinned);

  void closeToRight(String id) {
    final int edge = state.tabs.indexWhere((LocationTab tab) => tab.id == id);
    if (edge >= 0) {
      _keep(id, (int index, LocationTab tab) => index <= edge || tab.pinned);
    }
  }

  void _keep(String fallbackId, bool Function(int, LocationTab) test) {
    final List<LocationTab> kept = <LocationTab>[
      for (final (int index, LocationTab tab) in state.tabs.indexed)
        if (test(index, tab)) tab,
    ];
    if (kept.length == state.tabs.length) {
      return;
    }
    _commit(state.withTabs(kept));
    if (state.activeTab == null) {
      activate(fallbackId);
    }
  }

  void togglePin(String id) {
    final LocationTab? tab = state.tabWithId(id);
    if (tab != null) {
      _commit(_replaced(state, tab.copyWith(pinned: !tab.pinned)));
    }
  }

  List<LocationTab> get _stops {
    final String? rightId = _paired?.rightId;
    return state.visibleTabs
        .where((LocationTab tab) => tab.id != rightId)
        .toList();
  }

  void cycle(int step) {
    final List<LocationTab> tabs = _stops;
    if (tabs.length > 1) {
      final TabSplit? pair = _paired;
      final String? current = state.activeId == pair?.rightId
          ? pair?.leftId
          : state.activeId;
      final int index = tabs.indexWhere((LocationTab tab) => tab.id == current);
      activate(tabs[(index + step + tabs.length) % tabs.length].id);
    }
  }

  void goTo(int position) {
    final List<LocationTab> tabs = _stops;
    if (position >= 1 && position <= tabs.length) {
      activate(tabs[position - 1].id);
    }
  }

  void goBack() {
    if (state.canGoBack) {
      _step(_stepBack(state.activeTab!));
    }
  }

  void goForward() {
    if (state.canGoForward) {
      _step(_stepForward(state.activeTab!));
    }
  }

  void _step(LocationTab tab) {
    _commit(_replaced(state, tab).copyWith(splitFocus: SplitSide.left));
    _navigate(tab.route);
  }
}
