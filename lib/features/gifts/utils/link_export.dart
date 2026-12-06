import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_app/features/gifts/utils/gift_code_utils.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart';

final RegExp _formulaStart = RegExp(r'^[=+\-@\t\r]');
final RegExp _needsQuotes = RegExp(r'[",\r\n]');

List<GiftCodeMetadataResponse> _linkedGifts(
  List<GiftCodeMetadataResponse> gifts,
) {
  return gifts.where((gift) => gift.shareCode != null).toList();
}

String _pad(int value) => value.toString().padLeft(2, '0');

String _sheetDateTime(DateTime value) {
  final DateTime local = value.toLocal();
  return '${local.year}-${_pad(local.month)}-${_pad(local.day)} '
      '${_pad(local.hour)}:${_pad(local.minute)}';
}

String _csvCell(String value) {
  final String safe = _formulaStart.hasMatch(value) ? "'$value" : value;
  return _needsQuotes.hasMatch(safe) ? '"${safe.replaceAll('"', '""')}"' : safe;
}

String _expiryCell(FluxerLocalizations l10n, DateTime? expiresAt) {
  return expiresAt == null ? l10n.giftCsvNever : _sheetDateTime(expiresAt);
}

String _statusLabel(FluxerLocalizations l10n, GiftShareStateSchema state) {
  return switch (state) {
    GiftShareStateSchema.shared => l10n.giftCsvNotClaimed,
    GiftShareStateSchema.redeemed => l10n.giftCsvClaimed,
    GiftShareStateSchema.expired => l10n.giftLinkExpiredShort,
    GiftShareStateSchema.held ||
    GiftShareStateSchema.$unknown => l10n.giftCsvReady,
  };
}

String giftLinksText({
  required String giftBaseUrl,
  required List<GiftCodeMetadataResponse> gifts,
}) {
  return _linkedGifts(gifts)
      .map(
        (gift) => giftShareUrl(giftBaseUrl: giftBaseUrl, code: gift.shareCode!),
      )
      .join('\n');
}

String giftLinksCsv({
  required FluxerLocalizations l10n,
  required String giftBaseUrl,
  required List<GiftCodeMetadataResponse> gifts,
  Map<String, String> guildNames = const <String, String>{},
}) {
  final List<List<String>> rows = <List<String>>[
    <String>[
      l10n.giftCsvLength,
      l10n.giftCsvLink,
      l10n.giftCsvRules,
      l10n.giftCsvExpires,
      l10n.giftCsvStatus,
    ],
    for (final GiftCodeMetadataResponse gift in _linkedGifts(gifts))
      <String>[
        giftMetadataLengthText(l10n, gift),
        giftShareUrl(giftBaseUrl: giftBaseUrl, code: gift.shareCode!),
        giftRuleLines(
          l10n,
          gift.rules,
          includeAnyone: true,
          guildNames: guildNames,
        ).join(', '),
        _expiryCell(l10n, gift.linkExpiresAt),
        _statusLabel(l10n, gift.state),
      ],
  ];
  final String body = rows
      .map((row) => row.map(_csvCell).join(','))
      .join('\r\n');
  return '\uFEFF$body\r\n';
}

String giftLinksFileName(DateTime now) {
  return 'gift-links-${now.year}-${_pad(now.month)}-${_pad(now.day)}.csv';
}
