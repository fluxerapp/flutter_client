import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';

const List<SearchProviderEngine> kBuiltInTextSearchEngines = [
  SearchProviderEngine(
    id: 'google',
    name: 'Google',
    urlTemplate: 'https://www.google.com/search?q={query}',
    enabled: true,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'bing',
    name: 'Bing',
    urlTemplate: 'https://www.bing.com/search?q={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'duckduckgo',
    name: 'DuckDuckGo',
    urlTemplate: 'https://duckduckgo.com/?q={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'yahoo',
    name: 'Yahoo',
    urlTemplate: 'https://search.yahoo.com/search?p={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'ecosia',
    name: 'Ecosia',
    urlTemplate: 'https://www.ecosia.org/search?q={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'brave',
    name: 'Brave Search',
    urlTemplate: 'https://search.brave.com/search?q={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'startpage',
    name: 'Startpage',
    urlTemplate: 'https://www.startpage.com/do/dsearch?query={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'yandex',
    name: 'Yandex',
    urlTemplate: 'https://yandex.com/search/?text={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'wikipedia',
    name: 'Wikipedia',
    urlTemplate: 'https://en.wikipedia.org/w/index.php?search={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'youtube',
    name: 'YouTube',
    urlTemplate: 'https://www.youtube.com/results?search_query={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'github',
    name: 'GitHub',
    urlTemplate: 'https://github.com/search?q={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'reddit',
    name: 'Reddit',
    urlTemplate: 'https://www.reddit.com/search/?q={query}',
    enabled: false,
    isBuiltIn: true,
  ),
];

const List<SearchProviderEngine> kBuiltInTranslatorEngines = [
  SearchProviderEngine(
    id: 'google_translate',
    name: 'Google Translate',
    urlTemplate:
        'https://translate.google.com/?sl=auto&tl=auto&text={query}&op=translate',
    enabled: true,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'deepl',
    name: 'DeepL',
    urlTemplate: 'https://www.deepl.com/translator#auto/auto/{query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'bing_translator',
    name: 'Bing Translator',
    urlTemplate: 'https://www.bing.com/translator/?text={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'yandex_translate',
    name: 'Yandex Translate',
    urlTemplate: 'https://translate.yandex.com/?text={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'reverso',
    name: 'Reverso',
    urlTemplate:
        'https://www.reverso.net/text-translation#sl=auto&tl=eng&text={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'linguee',
    name: 'Linguee',
    urlTemplate:
        'https://www.linguee.com/english-german/search?source=auto&query={query}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'papago',
    name: 'Papago',
    urlTemplate: 'https://papago.naver.com/?st={query}',
    enabled: false,
    isBuiltIn: true,
  ),
];

const List<SearchProviderEngine> kBuiltInReverseImageEngines = [
  SearchProviderEngine(
    id: 'google_lens',
    name: 'Google Lens',
    urlTemplate: 'https://lens.google.com/uploadbyurl?url={url}',
    enabled: true,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'yandex',
    name: 'Yandex',
    urlTemplate: 'https://yandex.com/images/search?rpt=imageview&url={url}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'bing',
    name: 'Bing',
    urlTemplate:
        'https://www.bing.com/images/searchbyimage?cbir=sbi&imgurl={url}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'tineye',
    name: 'TinEye',
    urlTemplate: 'https://tineye.com/search?url={url}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'saucenao',
    name: 'SauceNAO',
    urlTemplate: 'https://saucenao.com/search.php?url={url}',
    enabled: false,
    isBuiltIn: true,
  ),
  SearchProviderEngine(
    id: 'iqdb',
    name: 'IQDB',
    urlTemplate: 'https://iqdb.org/?url={url}',
    enabled: false,
    isBuiltIn: true,
  ),
];

SearchProviderCategoryState createDefaultSearchProviderCategory(
  SearchProviderMode mode,
) {
  final builtIns = switch (mode) {
    SearchProviderMode.text => kBuiltInTextSearchEngines,
    SearchProviderMode.translate => kBuiltInTranslatorEngines,
    SearchProviderMode.image => kBuiltInReverseImageEngines,
  };
  return SearchProviderCategoryState(engines: builtIns);
}

SearchProviderCategoryState mergeSearchProviderCategory(
  SearchProviderMode mode,
  SearchProviderCategoryState? stored,
) {
  final defaults = createDefaultSearchProviderCategory(mode);
  if (stored == null) {
    return defaults;
  }
  if (stored.engines.isEmpty) {
    return defaults.copyWith(defaultEngineId: stored.defaultEngineId);
  }

  final storedById = {for (final engine in stored.engines) engine.id: engine};
  final mergedBuiltIns = defaults.engines.map((builtIn) {
    final storedEngine = storedById[builtIn.id];
    if (storedEngine == null) {
      return builtIn;
    }
    return builtIn.copyWith(enabled: storedEngine.enabled);
  }).toList();

  final customEngines = stored.engines
      .where((engine) => !engine.isBuiltIn)
      .toList();

  return SearchProviderCategoryState(
    engines: [...mergedBuiltIns, ...customEngines],
    defaultEngineId: stored.defaultEngineId,
  );
}
