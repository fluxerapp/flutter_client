class SearchProviderEngine {
  const SearchProviderEngine({
    required this.id,
    required this.name,
    required this.urlTemplate,
    required this.enabled,
    required this.isBuiltIn,
  });

  final String id;
  final String name;
  final String urlTemplate;
  final bool enabled;
  final bool isBuiltIn;

  SearchProviderEngine copyWith({
    String? id,
    String? name,
    String? urlTemplate,
    bool? enabled,
    bool? isBuiltIn,
  }) {
    return SearchProviderEngine(
      id: id ?? this.id,
      name: name ?? this.name,
      urlTemplate: urlTemplate ?? this.urlTemplate,
      enabled: enabled ?? this.enabled,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'name': name,
      'urlTemplate': urlTemplate,
      'enabled': enabled,
      'isBuiltIn': isBuiltIn,
    };
  }

  factory SearchProviderEngine.fromJson(Map<String, Object?> json) {
    return SearchProviderEngine(
      id: json['id']! as String,
      name: json['name']! as String,
      urlTemplate: json['urlTemplate']! as String,
      enabled: json['enabled'] as bool? ?? false,
      isBuiltIn: json['isBuiltIn'] as bool? ?? false,
    );
  }
}

String createCustomSearchProviderId() {
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  final random = DateTime.now().microsecondsSinceEpoch % 1000000;
  return 'custom_${timestamp}_$random';
}
