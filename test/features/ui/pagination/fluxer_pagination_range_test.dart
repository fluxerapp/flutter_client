import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_range.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_slot.dart';

List<Object> _describe(List<FluxerPaginationSlot> slots) => <Object>[
  for (final FluxerPaginationSlot slot in slots)
    switch (slot) {
      FluxerPaginationPage(:final int page) => page,
      FluxerPaginationEllipsis() => '…',
    },
];

void main() {
  group('buildFluxerPaginationRange', () {
    test('lists every page when they fit', () {
      expect(
        _describe(
          buildFluxerPaginationRange(
            currentPage: 2,
            totalPages: 5,
            maxVisible: 7,
          ),
        ),
        <Object>[1, 2, 3, 4, 5],
      );
    });

    test('keeps the first and last page around the current window', () {
      expect(
        _describe(
          buildFluxerPaginationRange(
            currentPage: 10,
            totalPages: 20,
            maxVisible: 7,
          ),
        ),
        <Object>[1, '…', 8, 9, 10, 11, 12, '…', 20],
      );
    });

    test('fills the window from the start', () {
      expect(
        _describe(
          buildFluxerPaginationRange(
            currentPage: 1,
            totalPages: 20,
            maxVisible: 7,
          ),
        ),
        <Object>[1, 2, 3, 4, 5, 6, '…', 20],
      );
    });

    test('never shows fewer than three slots', () {
      expect(
        _describe(
          buildFluxerPaginationRange(
            currentPage: 5,
            totalPages: 9,
            maxVisible: 1,
          ),
        ),
        <Object>[1, '…', 5, '…', 9],
      );
    });
  });

  test('visible slots adapt to the width', () {
    expect(fluxerPaginationVisibleSlots(400), 3);
    expect(fluxerPaginationVisibleSlots(600), 5);
    expect(fluxerPaginationVisibleSlots(1200), 7);
  });
}
