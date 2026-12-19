import 'dart:math' as math;

import 'package:fluxer_app/features/shell/domain/location_tab.dart';

const double kLocationTabHeight = 28;
const double kLocationTabWidth = 180;
const double kLocationTabMinWidth = 96;
const double kLocationTabActiveMinWidth = 128;
const double kLocationTabIconOnlyWidth = 40;
const double kLocationTabGap = 2;

Map<String, double> locationTabWidths(
  LocationTabsState state,
  double available,
) {
  final int inactive = math.max(0, state.tabs.length - 1);
  final double room = available - inactive * kLocationTabGap;
  final double spare = room - kLocationTabActiveMinWidth;
  if (inactive * kLocationTabMinWidth <= spare) {
    return _shareWidth(state, room, <String>{
      for (final LocationTab tab in state.tabs) tab.id,
    });
  }
  final int labelled =
      ((spare - inactive * kLocationTabIconOnlyWidth) /
              (kLocationTabMinWidth - kLocationTabIconOnlyWidth))
          .floor()
          .clamp(0, inactive);
  final int active = math.max(0, state.activeIndex);
  final List<(int, LocationTab)> byDistance =
      <(int, LocationTab)>[
        for (final (int index, LocationTab tab) in state.tabs.indexed)
          if (tab.id != state.activeId) (index, tab),
      ]..sort(((int, LocationTab) a, (int, LocationTab) b) {
        final int distance = (a.$1 - active).abs().compareTo(
          (b.$1 - active).abs(),
        );
        return distance != 0 ? distance : a.$1.compareTo(b.$1);
      });
  final Set<String> wide = <String>{
    ?state.activeId,
    for (final (int, LocationTab) entry in byDistance.take(labelled))
      entry.$2.id,
  };
  return _shareWidth(
    state,
    room - (inactive - labelled) * kLocationTabIconOnlyWidth,
    wide,
  );
}

Map<String, double> _shareWidth(
  LocationTabsState state,
  double room,
  Set<String> wide,
) {
  final int others = wide.length - 1;
  final double even = math.min(kLocationTabWidth, room / wide.length);
  final bool squeezed = even < kLocationTabActiveMinWidth;
  final double active = squeezed ? kLocationTabActiveMinWidth : even;
  final double other = squeezed && others > 0
      ? (room - kLocationTabActiveMinWidth) / others
      : even;
  return <String, double>{
    for (final LocationTab tab in state.tabs)
      tab.id: !wide.contains(tab.id)
          ? kLocationTabIconOnlyWidth
          : tab.id == state.activeId
          ? active
          : other,
  };
}
