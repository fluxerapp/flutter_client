import 'package:fluxer_app/features/quick_switcher/domain/result.dart';

int? movedQuickSwitcherSelection(
  List<QuickSwitcherResult> results,
  int selectedIndex,
  int delta,
) {
  if (results.isEmpty || delta == 0) {
    return null;
  }
  final int length = results.length;
  int index = selectedIndex < 0 ? (delta > 0 ? -1 : length) : selectedIndex;
  for (int step = 0; step < length; step++) {
    index = (index + delta.sign) % length;
    if (isQuickSwitcherExecutable(results[index])) {
      return index;
    }
  }
  return null;
}

int recomputedQuickSwitcherSelection({
  required List<QuickSwitcherResult> previousResults,
  required int previousIndex,
  required List<QuickSwitcherResult> results,
  required bool resetSelection,
}) {
  final int fallback = getFirstSelectableQuickSwitcherIndex(results);
  if (resetSelection ||
      previousIndex < 0 ||
      previousIndex >= previousResults.length) {
    return fallback;
  }
  final String identity = quickSwitcherResultIdentity(
    previousResults[previousIndex],
  );
  final int restored = results.indexWhere(
    (QuickSwitcherResult result) =>
        quickSwitcherResultIdentity(result) == identity,
  );
  return restored >= 0 ? restored : fallback;
}
