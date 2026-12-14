import 'package:fluxer_app/features/settings/domain/search_provider/built_in_engines.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';

class SearchEnginesState {
  const SearchEnginesState({
    SearchProviderCategoryState? textSearch,
    SearchProviderCategoryState? translators,
    SearchProviderCategoryState? reverseImage,
  }) : textSearch =
           textSearch ??
           const SearchProviderCategoryState(
             engines: kBuiltInTextSearchEngines,
           ),
       translators =
           translators ??
           const SearchProviderCategoryState(
             engines: kBuiltInTranslatorEngines,
           ),
       reverseImage =
           reverseImage ??
           const SearchProviderCategoryState(
             engines: kBuiltInReverseImageEngines,
           );

  final SearchProviderCategoryState textSearch;
  final SearchProviderCategoryState translators;
  final SearchProviderCategoryState reverseImage;

  String? get textSearchEngineId => textSearch.defaultEngineId;
  String? get reverseImageSearchEngineId => reverseImage.defaultEngineId;
  String? get translatorEngineId => translators.defaultEngineId;

  SearchEnginesState copyWith({
    SearchProviderCategoryState? textSearch,
    SearchProviderCategoryState? translators,
    SearchProviderCategoryState? reverseImage,
  }) {
    return SearchEnginesState(
      textSearch: textSearch ?? this.textSearch,
      translators: translators ?? this.translators,
      reverseImage: reverseImage ?? this.reverseImage,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'textSearch': textSearch.toJson(),
      'translators': translators.toJson(),
      'reverseImage': reverseImage.toJson(),
    };
  }

  factory SearchEnginesState.fromJson(Map<String, Object?> json) {
    SearchProviderCategoryState? readCategory(
      String key,
      SearchProviderMode mode,
    ) {
      final raw = json[key];
      if (raw is Map<String, Object?>) {
        return mergeSearchProviderCategory(
          mode,
          SearchProviderCategoryState.fromJson(raw),
        );
      }
      return null;
    }

    return SearchEnginesState(
      textSearch: readCategory('textSearch', SearchProviderMode.text),
      translators: readCategory('translators', SearchProviderMode.translate),
      reverseImage: readCategory('reverseImage', SearchProviderMode.image),
    );
  }

  factory SearchEnginesState.defaults() {
    return SearchEnginesState(
      textSearch: createDefaultSearchProviderCategory(SearchProviderMode.text),
      translators: createDefaultSearchProviderCategory(
        SearchProviderMode.translate,
      ),
      reverseImage: createDefaultSearchProviderCategory(
        SearchProviderMode.image,
      ),
    );
  }

  factory SearchEnginesState.fromLegacyJson(Map<String, Object?> json) {
    final defaults = SearchEnginesState.defaults();
    return defaults.copyWith(
      textSearch: defaults.textSearch.copyWith(
        defaultEngineId: json['textSearchEngineId'] as String?,
      ),
      translators: defaults.translators.copyWith(
        defaultEngineId: json['translatorEngineId'] as String?,
      ),
      reverseImage: defaults.reverseImage.copyWith(
        defaultEngineId: json['reverseImageSearchEngineId'] as String?,
      ),
    );
  }

  SearchProviderCategoryState categoryFor(SearchProviderMode mode) {
    return switch (mode) {
      SearchProviderMode.text => textSearch,
      SearchProviderMode.translate => translators,
      SearchProviderMode.image => reverseImage,
    };
  }

  SearchEnginesState updateCategory(
    SearchProviderMode mode,
    SearchProviderCategoryState category,
  ) {
    return switch (mode) {
      SearchProviderMode.text => copyWith(textSearch: category),
      SearchProviderMode.translate => copyWith(translators: category),
      SearchProviderMode.image => copyWith(reverseImage: category),
    };
  }

  SearchEnginesState mergeSyncedDefaults({
    String? textSearchEngineId,
    String? reverseImageSearchEngineId,
    String? translatorEngineId,
  }) {
    return copyWith(
      textSearch: textSearch.copyWith(defaultEngineId: textSearchEngineId),
      translators: translators.copyWith(defaultEngineId: translatorEngineId),
      reverseImage: reverseImage.copyWith(
        defaultEngineId: reverseImageSearchEngineId,
      ),
    );
  }
}
