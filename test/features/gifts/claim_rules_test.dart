import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/gifts/domain/claim_status.dart';
import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/test_l10n.dart';

void main() {
  final l10n = testL10n;

  UserPartialResponse user(String id, {String username = 'someone'}) {
    return UserPartialResponse(
      id: id,
      username: username,
      discriminator: '0000',
      globalName: null,
      avatar: null,
      avatarColor: null,
      flags: 0,
    );
  }

  GiftClaimRulesResponse rules({
    UserPartialResponse? recipient,
    GiftClaimGuildResponse? guild,
    bool nonPremiumOnly = false,
  }) {
    return GiftClaimRulesResponse(
      recipient: recipient,
      guild: guild,
      nonPremiumOnly: nonPremiumOnly,
    );
  }

  GiftCodeResponse gift({
    GiftClaimRulesResponse? claimRules,
    bool expired = false,
    String creatorId = 'creator',
  }) {
    return GiftCodeResponse(
      code: 'CODE',
      durationType: GiftCodeDurationTypeSchema.months,
      durationQuantity: 1,
      redeemed: false,
      createdBy: user(creatorId),
      rules: claimRules ?? rules(),
      expired: expired,
    );
  }

  GiftCodeMetadataResponse metadata({
    required String code,
    required GiftShareStateSchema state,
    required DateTime createdAt,
    GiftCodeDurationTypeSchema type = GiftCodeDurationTypeSchema.months,
    int quantity = 1,
  }) {
    return GiftCodeMetadataResponse(
      code: code,
      durationType: type,
      durationQuantity: quantity,
      createdBy: user('me'),
      rules: rules(),
      createdAt: createdAt,
      purchasedAt: createdAt,
      state: state,
      shareCode: null,
      linkExpiresAt: null,
    );
  }

  const GiftViewer viewer = GiftViewer(
    userId: 'viewer',
    hasPremium: false,
    guildNames: <String, String>{'g1': 'Local Name'},
  );

  group('giftClaimStatus', () {
    test('the sender gets the sender status', () {
      expect(
        giftClaimStatus(l10n, gift(creatorId: 'viewer'), viewer),
        isA<GiftSentByViewer>(),
      );
    });

    test('an expired link is blocked', () {
      final GiftClaimStatus status = giftClaimStatus(
        l10n,
        gift(expired: true),
        viewer,
      );
      expect(status, isA<GiftClaimBlocked>());
      expect((status as GiftClaimBlocked).expired, isTrue);
      expect(status.short, 'Link expired');
    });

    test('a gift for someone else is blocked', () {
      final GiftClaimStatus status = giftClaimStatus(
        l10n,
        gift(
          claimRules: rules(recipient: user('other', username: 'Alex')),
        ),
        viewer,
      );
      expect(status, isA<GiftClaimBlocked>());
      expect(
        (status as GiftClaimBlocked).reason,
        'This gift is for someone else.',
      );
      expect(status.short, 'For Alex');
    });

    test('a gift for the viewer is claimable', () {
      expect(
        giftClaimStatus(
          l10n,
          gift(claimRules: rules(recipient: user('viewer'))),
          viewer,
        ),
        isA<GiftClaimable>(),
      );
    });

    test('a community gift needs membership', () {
      const GiftClaimGuildResponse guild = GiftClaimGuildResponse(
        id: 'g2',
        name: 'Elsewhere',
      );
      final GiftClaimStatus status = giftClaimStatus(
        l10n,
        gift(claimRules: rules(guild: guild)),
        viewer,
      );
      expect(
        (status as GiftClaimBlocked).reason,
        'Only members of Elsewhere can claim this gift.',
      );
      expect(
        giftClaimStatus(
          l10n,
          gift(
            claimRules: rules(
              guild: const GiftClaimGuildResponse(id: 'g1', name: 'Remote'),
            ),
          ),
          viewer,
        ),
        isA<GiftClaimable>(),
      );
    });

    test('a non premium gift blocks premium viewers', () {
      const GiftViewer premiumViewer = GiftViewer(
        userId: 'viewer',
        hasPremium: true,
        guildNames: <String, String>{},
      );
      expect(
        giftClaimStatus(
          l10n,
          gift(claimRules: rules(nonPremiumOnly: true)),
          premiumViewer,
        ),
        isA<GiftClaimBlocked>(),
      );
      expect(
        giftClaimStatus(
          l10n,
          gift(claimRules: rules(nonPremiumOnly: true)),
          viewer,
        ),
        isA<GiftClaimable>(),
      );
    });
  });

  group('giftRuleLines', () {
    test('prefers the local community name', () {
      expect(
        giftRuleLines(
          l10n,
          rules(
            guild: const GiftClaimGuildResponse(id: 'g1', name: 'Remote'),
            nonPremiumOnly: true,
          ),
          includeAnyone: true,
          guildNames: viewer.guildNames,
        ),
        <String>['For members of Local Name', 'Only people without Plutonium'],
      );
    });

    test('only says anyone when asked', () {
      expect(
        giftRuleLines(
          l10n,
          rules(),
          includeAnyone: true,
          guildNames: const <String, String>{},
        ),
        <String>['Anyone with the link'],
      );
      expect(
        giftRuleLines(
          l10n,
          rules(),
          includeAnyone: false,
          guildNames: const <String, String>{},
        ),
        isEmpty,
      );
    });
  });

  group('giftLinkExpiryText', () {
    final DateTime now = DateTime.utc(2026, 12);

    test('is null without an expiry', () {
      expect(giftLinkExpiryText(l10n, null, now: now), isNull);
    });

    test('rounds to minutes, hours and days', () {
      expect(
        giftLinkExpiryText(
          l10n,
          now.add(const Duration(minutes: 9, seconds: 10)),
          now: now,
        ),
        'Link stops working in 10 minutes',
      );
      expect(
        giftLinkExpiryText(l10n, now.add(const Duration(hours: 5)), now: now),
        'Link stops working in 5 hours',
      );
      expect(
        giftLinkExpiryText(l10n, now.add(const Duration(days: 1)), now: now),
        'Link stops working in 1 day',
      );
    });

    test('says expired in the past', () {
      expect(
        giftLinkExpiryText(
          l10n,
          now.subtract(const Duration(minutes: 1)),
          now: now,
        ),
        'Link expired',
      );
    });
  });

  group('groupReadyGifts', () {
    test('groups held and expired gifts by length, oldest first', () {
      final List<List<GiftCodeMetadataResponse>> groups =
          groupReadyGifts(<GiftCodeMetadataResponse>[
            metadata(
              code: 'b',
              state: GiftShareStateSchema.held,
              createdAt: DateTime.utc(2026, 2),
            ),
            metadata(
              code: 'y',
              state: GiftShareStateSchema.held,
              createdAt: DateTime.utc(2026, 3),
              type: GiftCodeDurationTypeSchema.years,
            ),
            metadata(
              code: 'a',
              state: GiftShareStateSchema.expired,
              createdAt: DateTime.utc(2026),
            ),
            metadata(
              code: 's',
              state: GiftShareStateSchema.shared,
              createdAt: DateTime.utc(2025),
            ),
          ]);
      expect(
        groups.map((group) => group.map((gift) => gift.code).toList()),
        <List<String>>[
          <String>['a', 'b'],
          <String>['y'],
        ],
      );
    });
  });
}
