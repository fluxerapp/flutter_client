import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/url_template.dart';

class SearchProviderCategoryState {
  const SearchProviderCategoryState({
    required this.engines,
    this.defaultEngineId,
  });

  final List<SearchProviderEngine> engines;
  final String? defaultEngineId;

  List<SearchProviderEngine> get enabledEngines =>
      engines.where((engine) => engine.enabled).toList();

  List<SearchProviderEngine> get builtInEngines =>
      engines.where((engine) => engine.isBuiltIn).toList();

  List<SearchProviderEngine> get customEngines =>
      engines.where((engine) => !engine.isBuiltIn).toList();

  SearchProviderCategoryState copyWith({
    List<SearchProviderEngine>? engines,
    Object? defaultEngineId = _unset,
  }) {
    return SearchProviderCategoryState(
      engines: engines ?? this.engines,
      defaultEngineId: identical(defaultEngineId, _unset)
          ? this.defaultEngineId
          : defaultEngineId as String?,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'defaultEngineId': defaultEngineId,
      'engines': engines.map((engine) => engine.toJson()).toList(),
    };
  }

  factory SearchProviderCategoryState.fromJson(Map<String, Object?> json) {
    final rawEngines = json['engines'];
    return SearchProviderCategoryState(
      defaultEngineId: json['defaultEngineId'] as String?,
      engines: rawEngines is List
          ? rawEngines
                .whereType<Map<String, Object?>>()
                .map(SearchProviderEngine.fromJson)
                .toList()
          : const <SearchProviderEngine>[],
    );
  }

  SearchProviderCategoryState setEngineEnabled({
    required String engineId,
    required bool enabled,
  }) {
    final updatedEngines = engines.map((engine) {
      if (engine.id != engineId) {
        return engine;
      }
      return engine.copyWith(enabled: enabled);
    }).toList();

    final shouldClearDefault = !enabled && defaultEngineId == engineId;

    return copyWith(
      engines: updatedEngines,
      defaultEngineId: shouldClearDefault ? null : defaultEngineId,
    );
  }

  SearchProviderCategoryState setDefaultEngine(String engineId) {
    final updatedEngines = engines.map((engine) {
      if (engine.id == engineId) {
        return engine.copyWith(enabled: true);
      }
      return engine;
    }).toList();

    return copyWith(engines: updatedEngines, defaultEngineId: engineId);
  }

  SearchProviderCategoryState addCustomEngine({
    required String id,
    required String name,
    required String urlTemplate,
  }) {
    return copyWith(
      engines: [
        ...engines,
        SearchProviderEngine(
          id: id,
          name: name,
          urlTemplate: urlTemplate,
          enabled: true,
          isBuiltIn: false,
        ),
      ],
    );
  }

  SearchProviderCategoryState updateCustomEngine({
    required String engineId,
    required String name,
    required String urlTemplate,
  }) {
    final updatedEngines = engines.map((engine) {
      if (engine.id != engineId || engine.isBuiltIn) {
        return engine;
      }
      return engine.copyWith(name: name, urlTemplate: urlTemplate);
    }).toList();
    return copyWith(engines: updatedEngines);
  }

  SearchProviderCategoryState removeCustomEngine(String engineId) {
    final updatedEngines = engines
        .where((engine) => engine.id != engineId || engine.isBuiltIn)
        .toList();
    final shouldClearDefault = defaultEngineId == engineId;
    return copyWith(
      engines: updatedEngines,
      defaultEngineId: shouldClearDefault ? null : defaultEngineId,
    );
  }

  SearchProviderEngine? get defaultEngine {
    final String? id = defaultEngineId;
    if (id == null || id.isEmpty) {
      return null;
    }
    for (final SearchProviderEngine engine in engines) {
      if (engine.id == id && engine.enabled) {
        return engine;
      }
    }
    return null;
  }

  List<SearchProviderEngine> get nonDefaultEnabledEngines {
    final String? id = defaultEngine?.id;
    return <SearchProviderEngine>[
      for (final SearchProviderEngine engine in enabledEngines)
        if (engine.id != id) engine,
    ];
  }

  SearchProviderEngine? get effectiveDefaultEngine {
    final SearchProviderEngine? explicit = defaultEngine;
    if (explicit != null) {
      return explicit;
    }
    final List<SearchProviderEngine> enabled = enabledEngines;
    if (enabled.length == 1) {
      return enabled.first;
    }
    return null;
  }

  String? buildSearchUrl(String engineId, String query) {
    for (final SearchProviderEngine engine in engines) {
      if (engine.id != engineId) {
        continue;
      }
      return buildSearchProviderUrl(
        urlTemplate: engine.urlTemplate,
        value: query,
      );
    }
    return null;
  }

  static const Object _unset = Object();
}
