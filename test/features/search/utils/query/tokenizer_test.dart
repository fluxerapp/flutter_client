import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/chip.dart';
import 'package:fluxer_app/features/search/utils/query/tokenizer.dart';

void main() {
  group('tokenizeSearchQuery', () {
    test('marks keys, values and unapplied values as chips', () {
      final List<SearchChip> chips = tokenizeSearchQuery(
        'has:image -from:bob pinned:maybe',
      ).chips;
      expect(chips.map((SearchChip chip) => chip.role), <SearchChipRole>[
        SearchChipRole.key,
        SearchChipRole.value,
        SearchChipRole.key,
        SearchChipRole.value,
        SearchChipRole.key,
        SearchChipRole.unappliedValue,
      ]);
      expect(chips[2].exclude, isTrue);
      expect(chips[1].mutable, isFalse);
      expect(chips[3].mutable, isTrue);
    });

    test('resolves whole chip deletion around the caret', () {
      const String query = 'cats has:image from:bob';
      final SearchChip? hasValue = resolveSearchChipDeletion(
        query,
        14,
        isForward: false,
      );
      expect(hasValue?.start, 9);
      expect(hasValue?.end, 14);
      final SearchChip? fromKey = resolveSearchChipDeletion(
        query,
        20,
        isForward: false,
      );
      expect(fromKey?.role, SearchChipRole.key);
      expect(resolveSearchChipDeletion(query, 23, isForward: false), isNull);
      expect(resolveSearchChipDeletion(query, 2, isForward: false), isNull);
    });

    test('extracts from and mentions values for gateway member lookup', () {
      expect(
        searchUserFilterValues(
          'hello from:alice mentions:bob,carol -from:dan in:general',
        ),
        <String>['alice', 'bob', 'carol', 'dan'],
      );
    });
  });
}
