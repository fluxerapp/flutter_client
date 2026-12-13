import 'package:flutter/foundation.dart';

@immutable
class PremiumPlanOffer {
  const PremiumPlanOffer({
    required this.name,
    required this.price,
    required this.priceTemplate,
    required this.buttonLabel,
    required this.onPressed,
    required this.primary,
    this.note,
    this.loading = false,
  });

  final String name;
  final String? price;
  final String Function(String price) priceTemplate;
  final String? note;
  final String buttonLabel;
  final VoidCallback? onPressed;
  final bool primary;
  final bool loading;
}
