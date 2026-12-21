import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/strip_item.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';

extension TabArrangement on LocationTabsState {
  List<StripItem> get stripItems {
    final List<StripItem> items = <StripItem>[];
    final String? shownRightId = shownSplit?.rightId;
    String? previousGroupId;
    for (final LocationTab tab in tabs) {
      final TabGroup? group = groupWithId(tab.groupId);
      if (group != null && group.id != previousGroupId) {
        items.add(GroupStripItem(group));
      }
      previousGroupId = tab.groupId;
      if (group == null ||
          !group.collapsed ||
          tab.id == activeId ||
          tab.id == shownRightId) {
        items.add(TabStripItem(tab));
      }
    }
    return items;
  }

  List<LocationTab> get visibleTabs => <LocationTab>[
    for (final StripItem item in stripItems)
      if (item is TabStripItem) item.tab,
  ];

  StripSlots slotsFor(String id) =>
      groupWithId(id) == null ? _tabSlots(id) : _groupSlots(id);

  StripSlots _tabSlots(String id) {
    final List<StripItem> items = stripItems;
    final int position = items.indexWhere((StripItem item) => item.id == id);
    final List<StripItem> others = _without(items, id);
    final List<StripSlot> slots = <StripSlot>[];
    for (int index = 0; index <= others.length; index++) {
      final StripItem? previous = index == 0 ? null : others[index - 1];
      final StripItem? next = index == others.length ? null : others[index];
      if (_insidePair(previous, next)) {
        continue;
      }
      if (previous is GroupStripItem && !previous.group.collapsed) {
        slots.add((index: index, groupId: previous.id));
        continue;
      }
      final String? before = previous?.groupId;
      final String? after = next is TabStripItem ? next.groupId : null;
      if (before != null) {
        slots.add((index: index, groupId: before));
      }
      if (before == null || before != after) {
        slots.add((index: index, groupId: null));
      }
    }
    return (
      slots: slots,
      current: slots.indexOf((
        index: position,
        groupId: tabWithId(id)?.groupId,
      )),
    );
  }

  StripSlots _groupSlots(String groupId) {
    final List<StripItem> items = stripItems;
    final int position = items.indexWhere(
      (StripItem item) => item.id == groupId,
    );
    final List<StripItem> others = _without(items, groupId);
    final List<StripSlot> slots = <StripSlot>[
      for (int index = 0; index <= others.length; index++)
        if ((index == 0 ||
                index == others.length ||
                others[index - 1].groupId == null ||
                others[index - 1].groupId != others[index].groupId) &&
            !_insidePair(
              index == 0 ? null : others[index - 1],
              index == others.length ? null : others[index],
            ))
          (index: index, groupId: null),
    ];
    return (
      slots: slots,
      current: slots.indexOf((index: position, groupId: null)),
    );
  }

  bool _insidePair(StripItem? previous, StripItem? next) {
    final TabSplit? pair = split;
    return pair != null &&
        previous is TabStripItem &&
        previous.id == pair.leftId &&
        next is TabStripItem &&
        next.id == pair.rightId;
  }

  List<StripItem> _without(List<StripItem> items, String id) {
    final bool isGroup = groupWithId(id) != null;
    return items
        .where((StripItem item) => isGroup ? item.groupId != id : item.id != id)
        .toList();
  }

  LocationTabsState placed(String id, StripSlot slot) {
    final bool isGroup = groupWithId(id) != null;
    final TabSplit? pair = split;
    if (!isGroup && pair != null && pair.contains(id)) {
      final List<StripItem> rest = _without(stripItems, id);
      final StripItem? previous = slot.index > 0 && slot.index <= rest.length
          ? rest[slot.index - 1]
          : null;
      final StripItem? next = slot.index < rest.length
          ? rest[slot.index]
          : null;
      if (id == pair.leftId && previous?.id == pair.rightId) {
        return shifted(pair.rightId, 1);
      }
      if (id == pair.rightId && next?.id == pair.leftId) {
        return shifted(pair.leftId, -1);
      }
    }
    final List<LocationTab> moving = <LocationTab>[
      for (final LocationTab tab in tabs)
        if (isGroup ? tab.groupId == id : tab.id == id)
          if (isGroup) tab else tab.inGroup(slot.groupId),
    ];
    if (moving.isEmpty) {
      return this;
    }
    final List<StripItem> others = _without(stripItems, id);
    if (slot.index > others.length) {
      return this;
    }
    final StripItem? previous = slot.index == 0 ? null : others[slot.index - 1];
    final LocationTab? before =
        previous is GroupStripItem &&
            previous.group.collapsed &&
            previous.id == slot.groupId
        ? _tabAfterGroup(previous.id, except: id)
        : others
              .skip(slot.index)
              .map((StripItem item) => _firstTabOf(item, except: id))
              .nonNulls
              .firstOrNull;
    return _insertedBefore(before, moving, anchorId: isGroup ? null : id);
  }

  LocationTab? _firstTabOf(StripItem item, {required String except}) =>
      switch (item) {
        TabStripItem(:final LocationTab tab) => tab,
        GroupStripItem() => tabsInGroup(
          item.id,
        ).where((LocationTab tab) => tab.id != except).firstOrNull,
      };

  LocationTabsState shifted(String id, int step) {
    final StripSlots options = slotsFor(id);
    final int target = options.current + step;
    return options.current < 0 || target < 0 || target >= options.slots.length
        ? this
        : placed(id, options.slots[target]);
  }

  bool canShift(String id, int step) {
    final StripSlots options = slotsFor(id);
    final int target = options.current + step;
    return options.current >= 0 && target >= 0 && target < options.slots.length;
  }

  LocationTabsState withNewGroup(String tabId, {required String groupId}) {
    final Set<TabGroupColor> used = <TabGroupColor>{
      for (final TabGroup group in groups) group.color,
    };
    final TabGroup group = TabGroup(
      id: groupId,
      color: TabGroupColor.values.firstWhere(
        (TabGroupColor color) => !used.contains(color),
        orElse: () => TabGroupColor.grey,
      ),
    );
    return _arranged(
      tabs: <LocationTab>[
        for (final LocationTab tab in tabs)
          if (tab.id == tabId) tab.inGroup(groupId) else tab,
      ],
      groups: <TabGroup>[...groups, group],
      anchorId: tabId,
    );
  }

  LocationTabsState withTabInGroup(String tabId, String groupId) {
    final LocationTab? tab = tabWithId(tabId);
    return tab == null || tab.groupId == groupId || groupWithId(groupId) == null
        ? this
        : _insertedBefore(_tabAfterGroup(groupId, except: tabId), <LocationTab>[
            tab.inGroup(groupId),
          ], anchorId: tabId);
  }

  LocationTabsState withTabUngrouped(String tabId) {
    final LocationTab? tab = tabWithId(tabId);
    final String? groupId = tab?.groupId;
    if (tab == null || groupId == null) {
      return this;
    }
    return tabsInGroup(groupId).length == 1
        ? withoutGroup(groupId)
        : _insertedBefore(_tabAfterGroup(groupId, except: tabId), <LocationTab>[
            tab.inGroup(null),
          ], anchorId: tabId);
  }

  LocationTabsState withGroup(TabGroup changed) => _arranged(
    tabs: tabs,
    groups: <TabGroup>[
      for (final TabGroup group in groups)
        if (group.id == changed.id) changed else group,
    ],
  );

  LocationTabsState withoutGroup(String groupId) => withTabs(<LocationTab>[
    for (final LocationTab tab in tabs)
      if (tab.groupId == groupId) tab.inGroup(null) else tab,
  ]);

  LocationTabsState withTabs(List<LocationTab> next, {String? anchorId}) =>
      _arranged(tabs: next, groups: groups, anchorId: anchorId);

  LocationTab? _tabAfterGroup(String groupId, {required String except}) {
    final int last = tabs.lastIndexWhere(
      (LocationTab tab) => tab.groupId == groupId && tab.id != except,
    );
    return tabs
        .skip(last + 1)
        .where((LocationTab tab) => tab.id != except)
        .firstOrNull;
  }

  LocationTabsState _insertedBefore(
    LocationTab? before,
    List<LocationTab> moving, {
    String? anchorId,
  }) {
    final Set<String> ids = <String>{
      for (final LocationTab tab in moving) tab.id,
    };
    final List<LocationTab> rest = tabs
        .where((LocationTab tab) => !ids.contains(tab.id))
        .toList();
    final int index = before == null ? -1 : rest.indexOf(before);
    return withTabs(
      rest..insertAll(index < 0 ? rest.length : index, moving),
      anchorId: anchorId,
    );
  }

  LocationTabsState _arranged({
    required List<LocationTab> tabs,
    required List<TabGroup> groups,
    String? anchorId,
  }) {
    final (List<LocationTab> paired, TabSplit? keptSplit) = _pairTogether(
      tabs,
      anchorId,
    );
    final Set<String> placed = <String>{};
    final List<LocationTab> ordered = <LocationTab>[];
    for (final LocationTab tab in paired) {
      final String? groupId = tab.groupId;
      if (groupId == null) {
        ordered.add(tab);
      } else if (placed.add(groupId)) {
        ordered.addAll(
          paired.where((LocationTab other) => other.groupId == groupId),
        );
      }
    }
    return copyWith(
      tabs: ordered,
      groups: groups
          .where((TabGroup group) => placed.contains(group.id))
          .toList(),
      split: () => keptSplit,
      splitFocus: keptSplit == null ? SplitSide.left : null,
    );
  }

  (List<LocationTab>, TabSplit?) _pairTogether(
    List<LocationTab> tabs,
    String? anchorId,
  ) {
    final TabSplit? pair = split;
    if (pair == null) {
      return (tabs, null);
    }
    final LocationTab? left = tabs
        .where((LocationTab tab) => tab.id == pair.leftId)
        .firstOrNull;
    final LocationTab? right = tabs
        .where((LocationTab tab) => tab.id == pair.rightId)
        .firstOrNull;
    if (left == null || right == null) {
      return (tabs, null);
    }
    final bool anchorRight = anchorId == right.id;
    final LocationTab anchor = anchorRight ? right : left;
    final LocationTab partner = (anchorRight ? left : right).inGroup(
      anchor.groupId,
    );
    final List<LocationTab> rest = tabs
        .where((LocationTab tab) => tab.id != partner.id)
        .toList();
    final int at = rest.indexWhere((LocationTab tab) => tab.id == anchor.id);
    rest.insert(anchorRight ? at : at + 1, partner);
    return (rest, pair);
  }
}
