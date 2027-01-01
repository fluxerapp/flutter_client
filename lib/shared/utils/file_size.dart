import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:intl/intl.dart';

const int _kUnitBytes = 1024;

String fileSizeLabel(
  FluxerLocalizations l10n,
  int bytes, {
  bool alwaysShowFraction = true,
}) {
  final List<String> units = <String>[
    l10n.favoriteItemsSizeUnitByte,
    l10n.favoriteItemsSizeUnitKilobyte,
    l10n.favoriteItemsSizeUnitMegabyte,
    l10n.favoriteItemsSizeUnitGigabyte,
    l10n.favoriteItemsSizeUnitTerabyte,
  ];
  int unit = 0;
  double value = bytes < 0 ? 0 : bytes.toDouble();
  while (value >= _kUnitBytes && unit < units.length - 1) {
    value /= _kUnitBytes;
    unit++;
  }
  if ((value * 10).round() / 10 >= _kUnitBytes && unit < units.length - 1) {
    value /= _kUnitBytes;
    unit++;
  }
  final NumberFormat format = NumberFormat.decimalPattern(l10n.localeName)
    ..minimumFractionDigits = alwaysShowFraction && unit > 0 ? 1 : 0
    ..maximumFractionDigits = 1;
  return '${format.format(value)} ${units[unit]}';
}
