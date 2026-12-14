import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/template_error.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/url_template.dart';

void main() {
  group('validateSearchProviderTemplate', () {
    SearchProviderTemplateError? validate(
      String url, {
      SearchProviderMode mode = SearchProviderMode.text,
      String name = 'Mine',
    }) => validateSearchProviderTemplate(
      mode: mode,
      name: name,
      urlTemplate: url,
    );

    test('accepts a valid template', () {
      expect(validate('https://example.com/search?q={query}'), isNull);
      expect(
        validate(
          'https://example.com/lens?url={url}',
          mode: SearchProviderMode.image,
        ),
        isNull,
      );
      expect(validate('https://example.com/#{query}'), isNull);
    });

    test('needs a name and a URL', () {
      expect(
        validate('https://example.com/?q={query}', name: ' '),
        SearchProviderTemplateError.nameRequired,
      );
      expect(validate('  '), SearchProviderTemplateError.urlRequired);
    });

    test('needs the placeholder for the mode', () {
      expect(
        validate('https://example.com/?q={url}'),
        SearchProviderTemplateError.missingPlaceholder,
      );
      expect(
        validate(
          'https://example.com/?q={query}',
          mode: SearchProviderMode.image,
        ),
        SearchProviderTemplateError.missingPlaceholder,
      );
    });

    test('validates the whole URL', () {
      for (final String url in <String>[
        'example.com/search?q={query}',
        'https:///search?q={query}',
        'https://exa mple.com/search?q={query}',
        'https://example.com:99999/search?q={query}',
        'https://example.com:abc/search?q={query}',
        'https://ex<a>mple.com/search?q={query}',
        '{query}',
      ]) {
        expect(
          validate(url),
          SearchProviderTemplateError.invalidUrl,
          reason: url,
        );
      }
    });
  });
}
