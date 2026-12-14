import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';

@immutable
class SearchToken {
  const SearchToken({required this.kind, required this.value, this.label});

  SearchToken.has(MessageSearchContentFilter filter)
    : this(kind: SearchTokenKind.has, value: filter.hasValue);

  final SearchTokenKind kind;
  final String value;
  final String? label;

  String get signature => '${kind.key}:$value';

  Map<String, dynamic> toJson() => <String, dynamic>{
    'key': kind.key,
    'value': value,
    if (label != null) 'label': label,
  };

  static SearchToken? fromJson(Object? json) {
    if (json is! Map) {
      return null;
    }
    final Object? key = json['key'];
    final Object? value = json['value'];
    if (key is! String || value is! String || value.isEmpty) {
      return null;
    }
    final SearchTokenKind? kind = SearchTokenKind.fromKey(key);
    if (kind == null) {
      return null;
    }
    final Object? label = json['label'];
    return SearchToken(
      kind: kind,
      value: value,
      label: label is String && label.isNotEmpty ? label : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is SearchToken && other.kind == kind && other.value == value;

  @override
  int get hashCode => Object.hash(kind, value);
}
