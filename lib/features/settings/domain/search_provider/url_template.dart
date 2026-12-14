import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/template_error.dart';

const Set<String> _kHostRequiredSchemes = <String>{
  'http',
  'https',
  'ws',
  'wss',
  'ftp',
};

SearchProviderTemplateError? validateSearchProviderTemplate({
  required SearchProviderMode mode,
  required String name,
  required String urlTemplate,
}) {
  final String trimmedUrl = urlTemplate.trim();
  if (name.trim().isEmpty) {
    return SearchProviderTemplateError.nameRequired;
  }
  if (trimmedUrl.isEmpty) {
    return SearchProviderTemplateError.urlRequired;
  }
  final String placeholder = mode.placeholder;
  if (!trimmedUrl.contains(placeholder)) {
    return SearchProviderTemplateError.missingPlaceholder;
  }
  return isValidSearchProviderUrl(trimmedUrl.replaceAll(placeholder, 'test'))
      ? null
      : SearchProviderTemplateError.invalidUrl;
}

final RegExp _kForbiddenHostPattern = RegExp(
  r'[\s#%/:<>?@\[\\\]^|\x00-\x1f\x7f]',
);
const int _kMaxPort = 65535;

bool isValidSearchProviderUrl(String url) {
  final Uri? uri = Uri.tryParse(url);
  if (uri == null || !uri.hasScheme) {
    return false;
  }
  if (!_kHostRequiredSchemes.contains(uri.scheme.toLowerCase())) {
    return true;
  }
  if (uri.host.isEmpty || uri.port > _kMaxPort) {
    return false;
  }
  if (uri.host.contains(':')) {
    return true;
  }
  return !_kForbiddenHostPattern.hasMatch(Uri.decodeComponent(uri.host));
}

String buildSearchProviderUrl({
  required String urlTemplate,
  required String value,
}) {
  final encoded = Uri.encodeComponent(value);
  return urlTemplate
      .replaceAll('{query}', encoded)
      .replaceAll('{url}', encoded);
}
