import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/strip_item.dart';
import 'package:fluxer_app/features/shell/domain/tab_arrangement.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';

void main() {
  LocationTabsState strip(String layout, {String active = 'a'}) {
    final List<LocationTab> tabs = <LocationTab>[];
    final List<TabGroup> groups = <TabGroup>[];
    for (final String part in layout.split(' ')) {
      final List<String> pieces = part.split(':');
      final String? groupId = pieces.length > 1 ? pieces.last : null;
      if (groupId != null &&
          !groups.any((TabGroup group) => group.id == groupId)) {
        groups.add(
          TabGroup(
            id: groupId,
            color: TabGroupColor.grey,
            collapsed: groupId.startsWith('C'),
          ),
        );
      }
      tabs.add(
        LocationTab(
          id: pieces.first,
          route: '/${pieces.first}',
          groupId: groupId,
        ),
      );
    }
    return LocationTabsState(tabs: tabs, groups: groups, activeId: active);
  }

  String layout(LocationTabsState state) => state.tabs
      .map(
        (LocationTab tab) =>
            tab.groupId == null ? tab.id : '${tab.id}:${tab.groupId}',
      )
      .join(' ');

  List<String> items(LocationTabsState state) =>
      state.stripItems.map((StripItem item) => item.id).toList();

  test('a collapsed group shows only its chip and the open tab', () {
    expect(items(strip('a b:C c:C d')), <String>['a', 'C', 'd']);
    expect(items(strip('a b:C c:C d', active: 'c')), <String>[
      'a',
      'C',
      'c',
      'd',
    ]);
  });

  test('the only tab of a group keeps its place when it leaves', () {
    expect(layout(strip('a b:G c').withTabUngrouped('b')), 'a b c');
    expect(layout(strip('a b:G c').shifted('b', -1)), 'a b c');
    expect(layout(strip('a b:G c:H d').shifted('b', -1)), 'a b c:H d');
  });

  test('a place that no longer exists changes nothing', () {
    expect(layout(strip('a b').placed('a', (index: 5, groupId: null))), 'a b');
  });

  test('moving right walks into, through and out of a group', () {
    LocationTabsState state = strip('a b:G c:G d');
    final List<String> steps = <String>[];
    while (state.canShift('a', 1)) {
      state = state.shifted('a', 1);
      steps.add(layout(state));
    }
    expect(steps, <String>[
      'a:G b:G c:G d',
      'b:G a:G c:G d',
      'b:G c:G a:G d',
      'b:G c:G a d',
      'b:G c:G d a',
    ]);
    while (state.canShift('a', -1)) {
      state = state.shifted('a', -1);
    }
    expect(layout(state), 'a b:G c:G d');
  });

  test('a tab can drop into a collapsed group', () {
    final LocationTabsState state = strip('a b:C c:C d');
    final StripSlot slot = state
        .slotsFor('a')
        .slots
        .firstWhere((StripSlot slot) => slot.groupId == 'C');
    expect(layout(state.placed('a', slot)), 'b:C c:C a:C d');
  });

  test('a group moves as one block and never into another group', () {
    LocationTabsState state = strip('a b:G c:G d:H e:H f');
    state = state.shifted('G', 1);
    expect(layout(state), 'a d:H e:H b:G c:G f');
    state = state.shifted('G', 1);
    expect(layout(state), 'a d:H e:H f b:G c:G');
    expect(state.canShift('G', 1), isFalse);
    expect(layout(state.shifted('G', 1)), layout(state));
    expect(
      layout(state.shifted('G', -1).shifted('G', -1).shifted('G', -1)),
      'b:G c:G a d:H e:H f',
    );
  });

  test('grouped tabs stay together and empty groups go away', () {
    final LocationTabsState state = strip('a b:G c d');
    final LocationTabsState joined = state.withTabInGroup('d', 'G');
    expect(layout(joined), 'a b:G d:G c');
    expect(layout(joined.withTabUngrouped('b')), 'a d:G b c');
    expect(state.withTabUngrouped('b').groups, isEmpty);
    expect(layout(joined.withoutGroup('G')), 'a b d c');
    expect(joined.withoutGroup('G').groups, isEmpty);
  });

  test('a new group takes the first free color', () {
    final LocationTabsState state = strip(
      'a b:G c',
    ).withNewGroup('c', groupId: 'H');
    expect(state.groupWithId('H')!.color, TabGroupColor.blue);
    expect(layout(state), 'a b:G c:H');
  });
}
