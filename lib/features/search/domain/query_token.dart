import 'package:flutter/foundation.dart';

@immutable
class SearchQueryToken {
  const SearchQueryToken({
    required this.key,
    required this.value,
    required this.start,
    required this.end,
    required this.raw,
    required this.quoted,
    required this.exclude,
  });

  final String key;
  final String value;
  final int start;
  final int end;
  final String raw;
  final bool quoted;
  final bool exclude;

  int get valueStart => end - value.length;
}
