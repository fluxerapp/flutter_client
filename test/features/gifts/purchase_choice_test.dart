import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/gifts/domain/chat_send_offer.dart';
import 'package:fluxer_app/features/gifts/domain/purchase_choice.dart';
import 'package:fluxer_app/features/settings/services/premium_checkout_service.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_dart/export.dart';

void main() {
  group('GiftPurchaseChoice', () {
    test('round trips through json', () {
      const GiftPurchaseChoice choice = GiftPurchaseChoice(
        plan: PremiumCheckoutPlan.gift6Month,
        quantity: 3,
      );
      final GiftPurchaseChoice? restored = GiftPurchaseChoice.fromJson(
        choice.toJson(),
      );
      expect(restored?.plan, PremiumCheckoutPlan.gift6Month);
      expect(restored?.quantity, 3);
    });

    test('ignores subscriptions and bad data', () {
      expect(
        GiftPurchaseChoice.fromJson(<String, Object?>{
          'plan': 'monthly',
          'quantity': 1,
        }),
        isNull,
      );
      expect(
        GiftPurchaseChoice.fromJson(<String, Object?>{'plan': 'gift1Year'}),
        isNull,
      );
      expect(
        GiftPurchaseChoice.fromJson(<String, Object?>{
          'plan': 'gift1Year',
          'quantity': 0,
        })?.quantity,
        1,
      );
    });
  });

  test('chat send offers round trip through json', () {
    const GiftChatSendOffer offer = GiftChatSendOffer(
      codes: <String>['a', 'b'],
      durationType: GiftCodeDurationTypeSchema.years,
      durationQuantity: 1,
    );
    final GiftChatSendOffer restored = GiftChatSendOffer.fromJson(
      offer.toJson(),
    );
    expect(restored.codes, <String>['a', 'b']);
    expect(restored.durationType, GiftCodeDurationTypeSchema.years);
    expect(restored.durationQuantity, 1);
  });

  group('premiumSavingsPercent', () {
    test('compares against single months', () {
      expect(
        premiumSavingsPercent(monthlyMinor: 499, totalMinor: 4999, months: 12),
        17,
      );
      expect(
        premiumSavingsPercent(monthlyMinor: 499, totalMinor: 2699, months: 6),
        10,
      );
    });

    test('is null without a saving', () {
      expect(
        premiumSavingsPercent(monthlyMinor: 499, totalMinor: 499, months: 1),
        isNull,
      );
      expect(
        premiumSavingsPercent(monthlyMinor: 100, totalMinor: 700, months: 6),
        isNull,
      );
      expect(
        premiumSavingsPercent(monthlyMinor: null, totalMinor: 700, months: 6),
        isNull,
      );
    });
  });
}
