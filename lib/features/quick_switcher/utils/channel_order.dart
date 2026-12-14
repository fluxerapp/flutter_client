int compareQuickSwitcherChannelPositions(
  (int?, int, String) left,
  (int?, int, String) right,
) {
  final int byParent = (left.$1 ?? -1).compareTo(right.$1 ?? -1);
  if (byParent != 0) {
    return byParent;
  }
  final int byPosition = left.$2.compareTo(right.$2);
  if (byPosition != 0) {
    return byPosition;
  }
  final int? leftId = int.tryParse(left.$3);
  final int? rightId = int.tryParse(right.$3);
  if (leftId != null && rightId != null) {
    return leftId.compareTo(rightId);
  }
  return left.$3.compareTo(right.$3);
}
