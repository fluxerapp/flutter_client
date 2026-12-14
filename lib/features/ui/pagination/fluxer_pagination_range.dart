import 'dart:math' as math;

import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_slot.dart';

List<FluxerPaginationSlot> buildFluxerPaginationRange({
  required int currentPage,
  required int totalPages,
  required int maxVisible,
}) {
  if (totalPages <= 0) {
    return const <FluxerPaginationSlot>[];
  }
  final int effectiveMax = math.max(3, maxVisible);
  if (totalPages <= effectiveMax) {
    return <FluxerPaginationSlot>[
      for (int page = 1; page <= totalPages; page++) FluxerPaginationPage(page),
    ];
  }
  final int innerSlots = math.max(1, effectiveMax - 2);
  int start = currentPage - innerSlots ~/ 2;
  int end = currentPage + (innerSlots / 2).ceil() - 1;
  start = math.max(2, start);
  end = math.min(totalPages - 1, end);
  while (end - start + 1 < innerSlots) {
    if (start > 2) {
      start -= 1;
    } else if (end < totalPages - 1) {
      end += 1;
    } else {
      break;
    }
  }
  return <FluxerPaginationSlot>[
    const FluxerPaginationPage(1),
    if (start > 2) const FluxerPaginationEllipsis(leading: true),
    for (int page = start; page <= end; page++) FluxerPaginationPage(page),
    if (end < totalPages - 1) const FluxerPaginationEllipsis(leading: false),
    FluxerPaginationPage(totalPages),
  ];
}

int fluxerPaginationVisibleSlots(double width) {
  if (width <= 420) {
    return 3;
  }
  if (width <= 640) {
    return 5;
  }
  return 7;
}
