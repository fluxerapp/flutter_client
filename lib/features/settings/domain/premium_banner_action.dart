import 'package:flutter/foundation.dart';

@immutable
class PremiumBannerAction {
  const PremiumBannerAction({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;
}
