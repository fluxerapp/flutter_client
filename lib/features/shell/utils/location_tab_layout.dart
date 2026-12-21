import 'dart:math' as math;

import 'package:fluxer_app/features/shell/domain/location_tab.dart';

const double kLocationTabHeight = 28;
const double kLocationTabWidth = 180;
const double kLocationTabMinWidth = 96;
const double kLocationTabActiveMinWidth = 128;
const double kLocationTabIconOnlyWidth = 40;
const double kLocationTabGap = 2;

Map<String, double> locationTabWidths(
  List<LocationTab> tabs,
  String? activeId,
  double available, {
  String? partnerId,
}) {
  final String? partner =
      partnerId != activeId &&
          tabs.any((LocationTab tab) => tab.id == partnerId)
      ? partnerId
      : null;
  final int inactive = math.max(0, tabs.length - 1);
  final double room = available - inactive * kLocationTabGap;
  final double spare =
      room -
      kLocationTabActiveMinWidth -
      (partner == null ? 0 : kLocationTabActiveMinWidth - kLocationTabMinWidth);
  if (inactive * kLocationTabMinWidth <= spare) {
    return _shareWidth(
      tabs,
      <String>{?activeId, ?partner},
      room,
      <String>{for (final LocationTab tab in tabs) tab.id},
    );
  }
  final int labelled =
      ((spare - inactive * kLocationTabIconOnlyWidth) /
              (kLocationTabMinWidth - kLocationTabIconOnlyWidth))
          .floor()
          .clamp(0, inactive);
  final int active = math.max(
    0,
    tabs.indexWhere((LocationTab tab) => tab.id == activeId),
  );
  final List<(int, LocationTab)> byDistance =
      <(int, LocationTab)>[
        for (final (int index, LocationTab tab) in tabs.indexed)
          if (tab.id != activeId && tab.id != partner) (index, tab),
      ]..sort(((int, LocationTab) a, (int, LocationTab) b) {
        final int distance = (a.$1 - active).abs().compareTo(
          (b.$1 - active).abs(),
        );
        return distance != 0 ? distance : a.$1.compareTo(b.$1);
      });
  final Set<String> wide = <String>{
    ?activeId,
    ?partner,
    for (final (int, LocationTab) entry in byDistance.take(
      partner == null ? labelled : math.max(0, labelled - 1),
    ))
      entry.$2.id,
  };
  return _shareWidth(
    tabs,
    <String>{?activeId, ?partner},
    room - (tabs.length - wide.length) * kLocationTabIconOnlyWidth,
    wide,
  );
}

Map<String, double> _shareWidth(
  List<LocationTab> tabs,
  Set<String> prime,
  double room,
  Set<String> wide,
) {
  final int primeCount = prime.where(wide.contains).length;
  final int others = wide.length - primeCount;
  final double even = math.min(kLocationTabWidth, room / wide.length);
  final bool squeezed = even < kLocationTabActiveMinWidth;
  final double primeWidth = squeezed ? kLocationTabActiveMinWidth : even;
  final double other = squeezed && others > 0
      ? (room - primeCount * kLocationTabActiveMinWidth) / others
      : even;
  return <String, double>{
    for (final LocationTab tab in tabs)
      tab.id: !wide.contains(tab.id)
          ? kLocationTabIconOnlyWidth
          : prime.contains(tab.id)
          ? primeWidth
          : other,
  };
}
