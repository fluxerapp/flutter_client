import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String formatConjunctionList(FluxerLocalizations strings, List<String> items) {
  if (items.length < 2) {
    return items.firstOrNull ?? '';
  }
  if (items.length == 2) {
    return strings.listConjunctionPair(items.first, items.last);
  }
  return strings.listConjunctionLast(
    items.take(items.length - 1).reduce(strings.listConjunctionMiddle),
    items.last,
  );
}
