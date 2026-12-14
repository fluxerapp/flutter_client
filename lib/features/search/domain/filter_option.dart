class SearchFilterOption {
  const SearchFilterOption({
    required this.key,
    this.requiresValue = false,
    this.requiresGuild = false,
    this.dmEligible = false,
    this.values,
    this.defaultValue,
  });

  final String key;
  final bool requiresValue;
  final bool requiresGuild;
  final bool dmEligible;
  final List<String>? values;
  final String? defaultValue;

  String get syntaxLabel => '$key:';

  bool get isNegated => key.startsWith('-');

  String get baseKey => isNegated ? key.substring(1) : key;

  bool get needsValue => requiresValue || (values?.isNotEmpty ?? false);
}
