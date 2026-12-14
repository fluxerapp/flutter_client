import 'package:flutter/foundation.dart';

enum SearchChipRole { key, value, unappliedValue }

@immutable
class SearchChip {
  const SearchChip({
    required this.role,
    required this.key,
    required this.exclude,
    required this.start,
    required this.end,
    required this.mutable,
  });

  final SearchChipRole role;
  final String key;
  final bool exclude;
  final int start;
  final int end;
  final bool mutable;

  @override
  bool operator ==(Object other) =>
      other is SearchChip &&
      other.role == role &&
      other.key == key &&
      other.exclude == exclude &&
      other.start == start &&
      other.end == end &&
      other.mutable == mutable;

  @override
  int get hashCode => Object.hash(role, key, exclude, start, end, mutable);
}
