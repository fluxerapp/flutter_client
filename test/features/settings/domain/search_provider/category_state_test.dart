import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engines_state.dart';

void main() {
  group('lookup', () {
    test('alternates exclude the default engine', () {
      final SearchProviderCategoryState category = SearchEnginesState.defaults()
          .reverseImage
          .setEngineEnabled(engineId: 'tineye', enabled: true)
          .setDefaultEngine('tineye');
      expect(category.defaultEngine?.id, 'tineye');
      expect(category.nonDefaultEnabledEngines.map((e) => e.id), <String>[
        'google_lens',
      ]);
    });

    test('a disabled default is not used', () {
      final SearchProviderCategoryState category = SearchEnginesState.defaults()
          .reverseImage
          .copyWith(defaultEngineId: 'tineye');
      expect(category.defaultEngine, isNull);
    });
  });
}
