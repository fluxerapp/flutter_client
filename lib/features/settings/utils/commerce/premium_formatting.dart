import 'dart:math' as math;

import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_dart/export.dart';
import 'package:intl/intl.dart';

const Set<String> _stripeTwoDecimalWholeUnitCurrencies = {'ISK', 'HUF', 'UGX'};

String? formatPremiumMinorUnitPrice({
  required int? amountMinor,
  required String? currency,
  required String locale,
}) {
  if (amountMinor == null || currency == null || currency.isEmpty) {
    return null;
  }
  final bool wholeUnitDisplay = _stripeTwoDecimalWholeUnitCurrencies.contains(
    currency.toUpperCase(),
  );
  final int fractionDigits = wholeUnitDisplay
      ? 0
      : NumberFormat.simpleCurrency(
              name: currency,
              locale: locale,
            ).decimalDigits ??
            2;
  final int exponent = wholeUnitDisplay ? 2 : fractionDigits;
  final double major = amountMinor / math.pow(10, exponent).toDouble();
  return NumberFormat.simpleCurrency(
    name: currency,
    locale: locale,
    decimalDigits: fractionDigits,
  ).format(major);
}

String formatPremiumPriceLabel({
  required int? amountMinor,
  required String? currency,
  required String locale,
  String placeholder = '...',
}) {
  final String? formatted = formatPremiumMinorUnitPrice(
    amountMinor: amountMinor,
    currency: currency,
    locale: locale,
  );
  return formatted ?? placeholder;
}

String formatBasisPointsPercent({
  required int basisPoints,
  required String locale,
}) {
  final int decimalDigits = basisPoints % 100 == 0
      ? 0
      : basisPoints % 10 == 0
      ? 1
      : 2;
  return NumberFormat.decimalPercentPattern(
    locale: locale,
    decimalDigits: decimalDigits,
  ).format(basisPoints / 10000);
}

String formatPremiumShortDate(DateTime date, String locale) {
  return DateFormat.yMMMd(locale).format(date.toLocal());
}

String? priceIdsCurrencyCode(PremiumCurrency currency) {
  return currency.isEmpty ? null : currency;
}

String? giftCurrencyCode(PremiumCurrency? currency) {
  if (currency == null || currency.isEmpty) {
    return null;
  }
  return currency;
}

int? premiumSavingsPercent({
  required int? monthlyMinor,
  required int? totalMinor,
  required int months,
}) {
  if (monthlyMinor == null ||
      totalMinor == null ||
      monthlyMinor <= 0 ||
      months <= 1) {
    return null;
  }
  final int percent = ((1 - totalMinor / (monthlyMinor * months)) * 100)
      .round();
  return percent > 0 ? percent : null;
}

String formatPremiumVideoResolution(int height) {
  return height >= 2160 ? '4K' : '${height}p';
}

String formatPremiumFileSize(int bytes) =>
    formatAttachmentByteSize(bytes) ?? '';

String formatPremiumCount(int value, String locale) {
  return NumberFormat.decimalPattern(locale).format(value);
}
