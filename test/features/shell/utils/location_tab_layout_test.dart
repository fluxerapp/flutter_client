import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_layout.dart';

void main() {
  LocationTabsState state(int count, {int active = 0}) => LocationTabsState(
    tabs: <LocationTab>[
      for (int i = 0; i < count; i++) LocationTab(id: '$i', route: '/$i'),
    ],
    activeId: '$active',
  );

  List<double> widths(LocationTabsState tabs, double available) =>
      locationTabWidths(tabs.tabs, tabs.activeId, available).values.toList();

  double used(List<double> widths) =>
      widths.fold<double>(0, (double a, double b) => a + b) +
      (widths.length - 1) * kLocationTabGap;

  test('tabs keep their full width while there is room', () {
    expect(widths(state(3), 800), everyElement(kLocationTabWidth));
  });

  test('tabs shrink evenly and fill the strip', () {
    final List<double> result = widths(state(4), 600);
    expect(result.toSet(), hasLength(1));
    expect(used(result), closeTo(600, 0.01));
  });

  test('the active tab never drops below its minimum', () {
    final List<double> result = widths(state(5), 560);
    expect(result.first, kLocationTabActiveMinWidth);
    expect(result.skip(1), everyElement(greaterThanOrEqualTo(96)));
    expect(used(result), closeTo(560, 0.01));
  });

  test('far tabs collapse to icons first', () {
    final List<double> result = widths(state(9, active: 4), 600);
    expect(result[4], greaterThanOrEqualTo(kLocationTabActiveMinWidth));
    expect(result[3], greaterThanOrEqualTo(kLocationTabMinWidth));
    expect(result.first, kLocationTabIconOnlyWidth);
    expect(result.last, kLocationTabIconOnlyWidth);
    expect(used(result), closeTo(600, 0.01));
  });
}
