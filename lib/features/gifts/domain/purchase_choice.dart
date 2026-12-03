import 'package:fluxer_app/features/settings/services/premium_checkout_service.dart';

class GiftPurchaseChoice {
  const GiftPurchaseChoice({required this.plan, required this.quantity});

  static GiftPurchaseChoice? fromJson(Map<String, Object?> json) {
    final Object? planName = json['plan'];
    final Object? quantity = json['quantity'];
    final PremiumCheckoutPlan? plan = PremiumCheckoutPlan.values
        .where((PremiumCheckoutPlan value) => value.name == planName)
        .firstOrNull;
    if (plan == null || !plan.isGift || quantity is! num) {
      return null;
    }
    return GiftPurchaseChoice(
      plan: plan,
      quantity: quantity.floor() < 1 ? 1 : quantity.floor(),
    );
  }

  final PremiumCheckoutPlan plan;
  final int quantity;

  Map<String, Object?> toJson() => <String, Object?>{
    'plan': plan.name,
    'quantity': quantity,
  };
}
