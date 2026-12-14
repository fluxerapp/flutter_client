import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engines_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';

void main() {
  group('defaults', () {
    test('no category presets a default engine', () {
      final SearchEnginesState state = SearchEnginesState.defaults();
      expect(state.textSearchEngineId, isNull);
      expect(state.reverseImageSearchEngineId, isNull);
      expect(state.translatorEngineId, isNull);
      expect(state.textSearch.defaultEngine, isNull);
    });

    test('the suggested engine stays enabled for the picker', () {
      final SearchProviderCategoryState category =
          SearchEnginesState.defaults().reverseImage;
      expect(category.enabledEngines.map((e) => e.id), <String>['google_lens']);
      expect(category.effectiveDefaultEngine?.id, 'google_lens');
      expect(category.defaultEngine, isNull);
    });

    test('a stored default survives loading', () {
      final SearchEnginesState stored = SearchEnginesState.defaults()
          .updateCategory(
            SearchProviderMode.text,
            SearchEnginesState.defaults().textSearch.setDefaultEngine('bing'),
          );
      final SearchEnginesState loaded = SearchEnginesState.fromJson(
        stored.toJson(),
      );
      expect(loaded.textSearchEngineId, 'bing');
      expect(loaded.textSearch.defaultEngine?.name, 'Bing');
      expect(loaded.reverseImageSearchEngineId, isNull);
    });

    test('a stored empty default is not replaced by a preset', () {
      final Map<String, Object?> json = SearchEnginesState.defaults().toJson();
      final SearchEnginesState loaded = SearchEnginesState.fromJson(json);
      expect(loaded.textSearchEngineId, isNull);
      expect(loaded.translatorEngineId, isNull);
    });

    test('legacy stored defaults are kept', () {
      final SearchEnginesState loaded = SearchEnginesState.fromLegacyJson(
        const <String, Object?>{
          'textSearchEngineId': 'duckduckgo',
          'reverseImageSearchEngineId': 'tineye',
        },
      );
      expect(loaded.textSearchEngineId, 'duckduckgo');
      expect(loaded.reverseImageSearchEngineId, 'tineye');
      expect(loaded.translatorEngineId, isNull);
    });

    test('synced defaults replace local ones', () {
      final SearchEnginesState merged = SearchEnginesState.defaults()
          .mergeSyncedDefaults(reverseImageSearchEngineId: 'bing');
      expect(merged.reverseImageSearchEngineId, 'bing');
      expect(merged.textSearchEngineId, isNull);
    });
  });
}
