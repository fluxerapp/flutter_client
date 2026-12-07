import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/gifts/utils/link_export.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/test_l10n.dart';

void main() {
  final l10n = testL10n;

  GiftCodeMetadataResponse gift({
    required String code,
    required String? shareCode,
    GiftShareStateSchema state = GiftShareStateSchema.shared,
    DateTime? linkExpiresAt,
    GiftClaimGuildResponse? guild,
  }) {
    return GiftCodeMetadataResponse(
      code: code,
      durationType: GiftCodeDurationTypeSchema.months,
      durationQuantity: 1,
      createdBy: const UserPartialResponse(
        id: 'me',
        username: 'me',
        discriminator: '0000',
        globalName: null,
        avatar: null,
        avatarColor: null,
        flags: 0,
      ),
      rules: GiftClaimRulesResponse(
        recipient: null,
        guild: guild,
        nonPremiumOnly: false,
      ),
      createdAt: DateTime.utc(2026),
      purchasedAt: DateTime.utc(2026),
      state: state,
      shareCode: shareCode,
      linkExpiresAt: linkExpiresAt,
    );
  }

  test('links text lists only gifts with a link', () {
    expect(
      giftLinksText(
        giftBaseUrl: 'https://fluxer.gift/',
        gifts: <GiftCodeMetadataResponse>[
          gift(code: '1', shareCode: 'AAA'),
          gift(code: '2', shareCode: null, state: GiftShareStateSchema.held),
          gift(code: '3', shareCode: 'BBB'),
        ],
      ),
      'https://fluxer.gift/AAA\nhttps://fluxer.gift/BBB',
    );
  });

  test('csv has a header, quotes cells and guards formulas', () {
    final String csv = giftLinksCsv(
      l10n: l10n,
      giftBaseUrl: 'https://fluxer.gift',
      gifts: <GiftCodeMetadataResponse>[
        gift(
          code: '1',
          shareCode: 'AAA',
          guild: const GiftClaimGuildResponse(id: 'g', name: '=Cool, Club'),
        ),
        gift(code: '2', shareCode: null, state: GiftShareStateSchema.held),
      ],
    );
    expect(csv.startsWith('\uFEFF'), isTrue);
    final List<String> lines = csv.substring(1).trimRight().split('\r\n');
    expect(lines, hasLength(2));
    expect(
      lines.first,
      'Length,Link,Who can claim it,Link stops working,Status',
    );
    expect(
      lines.last,
      '1 month,https://fluxer.gift/AAA,"For members of =Cool, Club",Never,Not '
      'claimed yet',
    );
  });

  test('a cell that starts like a formula is escaped', () {
    final String csv = giftLinksCsv(
      l10n: l10n,
      giftBaseUrl: 'https://fluxer.gift',
      gifts: <GiftCodeMetadataResponse>[
        gift(
          code: '1',
          shareCode: 'AAA',
          guild: const GiftClaimGuildResponse(id: 'g', name: 'Club'),
        ),
      ],
    );
    expect(csv, contains(',For members of Club,'));
    expect(
      giftLinksCsv(
        l10n: l10n,
        giftBaseUrl: '=evil',
        gifts: <GiftCodeMetadataResponse>[gift(code: '1', shareCode: 'A')],
      ),
      contains(",'=evil/A,"),
    );
  });

  test('file name uses the local date', () {
    expect(
      giftLinksFileName(DateTime(2026, 3, 7)),
      'gift-links-2026-03-07.csv',
    );
  });
}
