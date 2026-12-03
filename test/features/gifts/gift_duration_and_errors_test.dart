import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/gifts/utils/gift_redeem_errors.dart';
import 'package:fluxer_dart/export.dart';
import '../../helpers/test_l10n.dart';

void main() {
  final l10n = testL10n;

  GiftCodeResponse gift({
    required GiftCodeDurationTypeSchema type,
    required int quantity,
  }) {
    return GiftCodeResponse(
      code: 'TEST',
      durationType: type,
      durationQuantity: quantity,
      redeemed: false,
      rules: const GiftClaimRulesResponse(
        recipient: null,
        guild: null,
        nonPremiumOnly: false,
      ),
      expired: false,
    );
  }

  group('giftDurationText', () {
    test('quantity 0 is visionary lifetime', () {
      expect(
        giftDurationText(
          l10n,
          gift(type: GiftCodeDurationTypeSchema.months, quantity: 0),
        ),
        'Visionary (lifetime Plutonium)',
      );
    });

    test('formats months and years', () {
      expect(
        giftDurationText(
          l10n,
          gift(type: GiftCodeDurationTypeSchema.months, quantity: 1),
        ),
        '1 month of Plutonium',
      );
      expect(
        giftDurationText(
          l10n,
          gift(type: GiftCodeDurationTypeSchema.years, quantity: 2),
        ),
        '2 years of Plutonium',
      );
    });
  });

  group('giftRedeemFailureFromDio', () {
    DioException dioWithCode(String? code, {int status = 400}) {
      return DioException(
        requestOptions: RequestOptions(path: '/gifts/x'),
        response: Response<Map<String, Object?>>(
          requestOptions: RequestOptions(path: '/gifts/x'),
          statusCode: status,
          data: code == null
              ? <String, Object?>{}
              : <String, Object?>{'code': code},
        ),
      );
    }

    test('maps known ApiErrorCode values', () {
      expect(
        giftRedeemFailureFromDio(dioWithCode('UNKNOWN_GIFT_CODE')),
        GiftRedeemFailure.invalid,
      );
      expect(
        giftRedeemFailureFromDio(dioWithCode('GIFT_CODE_ALREADY_REDEEMED')),
        GiftRedeemFailure.alreadyRedeemed,
      );
      expect(
        giftRedeemFailureFromDio(
          dioWithCode('CANNOT_REDEEM_PLUTONIUM_WITH_VISIONARY'),
        ),
        GiftRedeemFailure.visionaryCannotRedeem,
      );
    });

    test('maps claim rule errors', () {
      expect(
        giftRedeemFailureFromDio(dioWithCode('GIFT_LINK_EXPIRED')),
        GiftRedeemFailure.linkExpired,
      );
      expect(
        giftRedeemFailureFromDio(dioWithCode('GIFT_CODE_RECIPIENT_ONLY')),
        GiftRedeemFailure.recipientOnly,
      );
      expect(
        giftRedeemFailureFromDio(
          dioWithCode('GIFT_CODE_COMMUNITY_MEMBERS_ONLY'),
        ),
        GiftRedeemFailure.communityMembersOnly,
      );
      expect(
        giftRedeemFailureFromDio(dioWithCode('GIFT_CODE_NON_PREMIUM_ONLY')),
        GiftRedeemFailure.nonPremiumOnly,
      );
    });

    test('claim rule errors have messages and others do not', () {
      expect(
        giftClaimFailureText(l10n, GiftRedeemFailure.linkExpired),
        'This gift link has expired.',
      );
      expect(
        giftClaimFailureText(l10n, GiftRedeemFailure.communityMembersOnly),
        'Only members of the community this gift is for can claim it.',
      );
      expect(giftClaimFailureText(l10n, GiftRedeemFailure.invalid), isNull);
    });

    test('maps gift update errors to messages', () {
      expect(
        giftUpdateFailureText(
          l10n,
          dioWithCode('STRIPE_GIFT_REDEMPTION_IN_PROGRESS'),
        ),
        'Someone is claiming this gift right now. Try again in a moment.',
      );
      expect(
        giftUpdateFailureText(l10n, StateError('boom')),
        'Try again in a moment.',
      );
    });

    test('maps bare 404 to notFound', () {
      expect(
        giftRedeemFailureFromDio(dioWithCode(null, status: 404)),
        GiftRedeemFailure.notFound,
      );
    });
  });
}
